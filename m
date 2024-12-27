From: "Mitchell Skaggs" <skaggsm333@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] syslinux: fix incompatible pointer type for `setjmp` and `longjmp`
Date: Fri, 27 Dec 2024 02:26:27 +0000
Message-ID: <368469.patch.204dc2012100@nixpkgs.nixlore.dev>
In-Reply-To: <368469@nixpkgs.nixlore.dev>
References: <368469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368469/commits/204dc2012100ccc9c52150226f542a6a4ab25f3f
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sy/syslinux/fix-longjmp-calls.patch       | 22 +++++++++++++++++++
 pkgs/by-name/sy/syslinux/package.nix          |  8 +++----
 2 files changed, 26 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/sy/syslinux/fix-longjmp-calls.patch

diff --git a/pkgs/by-name/sy/syslinux/fix-longjmp-calls.patch b/pkgs/by-name/sy/syslinux/fix-longjmp-calls.patch
new file mode 100644
index 000000000000..36ecf0cf8e37
--- /dev/null
+++ b/pkgs/by-name/sy/syslinux/fix-longjmp-calls.patch
@@ -0,0 +1,22 @@
+diff --git a/efi/main.c b/efi/main.c
+index 6a748412..a914e31a 100644
+--- a/efi/main.c
++++ b/efi/main.c
+@@ -187,7 +187,7 @@ __export void local_boot(uint16_t ax)
+      * Inform the firmware that we failed to execute correctly, which
+      * will trigger the next entry in the EFI Boot Manager list.
+      */
+-    longjmp(&load_error_buf, 1);
++    longjmp(load_error_buf, 1);
+ }
+ 
+ void bios_timer_cleanup(void)
+@@ -1385,7 +1385,7 @@ EFI_STATUS efi_main(EFI_HANDLE image, EFI_SYSTEM_TABLE *table)
+		status = uefi_call_wrapper(in->ReadKeyStroke, 2, in, &key);
+ 	} while (status == EFI_SUCCESS);
+ 
+-	if (!setjmp(&load_error_buf))
++	if (!setjmp(load_error_buf))
+		load_env32(NULL);
+ 
+	/* load_env32() failed.. cancel timer and bailout */
diff --git a/pkgs/by-name/sy/syslinux/package.nix b/pkgs/by-name/sy/syslinux/package.nix
index da992812ab76..eb25953d54d2 100644
--- a/pkgs/by-name/sy/syslinux/package.nix
+++ b/pkgs/by-name/sy/syslinux/package.nix
@@ -78,6 +78,9 @@ stdenv.mkDerivation {
         name = "0027-use-correct-type-for-size.patch";
         hash = "sha256-5nlKwIbXpZEyBrBSq9Zg0D+PRF7/kzEG13WzpwzDpPA=";
       })
+      # gnu-efi changed their definition to already be a 1-elem array, don't double-ref it.
+      # https://github.com/ncroxon/gnu-efi/commit/5b74db0e154ffd2fba4bcc254069844f21913988
+      ./fix-longjmp-calls.patch
     ];
 
   postPatch = ''
@@ -120,10 +123,7 @@ stdenv.mkDerivation {
   # gcc-10. Otherwise build fails as:
   #   ld: acpi/xsdt.o:/build/syslinux-b404870/com32/gpllib/../gplinclude/memory.h:40: multiple definition of
   #     `e820_types'; memory.o:/build/syslinux-b404870/com32/gpllib/../gplinclude/memory.h:40: first defined here
-  # and with gcc14+ also:
-  #  /build/source/com32/chain/chain.c:517:44:
-  #   error: passing argument 3 of 'loadfile' from incompatible pointer type
-  env.NIX_CFLAGS_COMPILE = "-fcommon -Wno-error=incompatible-pointer-types";
+  env.NIX_CFLAGS_COMPILE = "-fcommon";
 
   makeFlags =
     [
