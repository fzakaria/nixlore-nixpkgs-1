From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crc-reveng: init at 3.0.6
Date: Mon, 20 Jan 2025 02:30:57 +0000
Message-ID: <375220.patch.1628102aec79@nixpkgs.nixlore.dev>
In-Reply-To: <375220@nixpkgs.nixlore.dev>
References: <375220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375220/commits/1628102aec798fca89fe4fce753ffc1c6e20e7df
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configure_for_64_bit_system.patch         | 20 +++++++
 .../do_not_hardcode_gcc_in_makefile.patch     | 12 ++++
 .../no_exe_extension_for_unix.patch           | 13 ++++
 pkgs/by-name/cr/crc-reveng/package.nix        | 60 +++++++++++++++++++
 4 files changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/cr/crc-reveng/configure_for_64_bit_system.patch
 create mode 100644 pkgs/by-name/cr/crc-reveng/do_not_hardcode_gcc_in_makefile.patch
 create mode 100644 pkgs/by-name/cr/crc-reveng/no_exe_extension_for_unix.patch
 create mode 100644 pkgs/by-name/cr/crc-reveng/package.nix

diff --git a/pkgs/by-name/cr/crc-reveng/configure_for_64_bit_system.patch b/pkgs/by-name/cr/crc-reveng/configure_for_64_bit_system.patch
new file mode 100644
index 000000000000..a292a88a3755
--- /dev/null
+++ b/pkgs/by-name/cr/crc-reveng/configure_for_64_bit_system.patch
@@ -0,0 +1,20 @@
+diff --git a/config.h b/config.h
+index 112c9ac..f592b29 100644
+--- a/config.h
++++ b/config.h
+@@ -73,13 +73,13 @@
+ 
+ /* Size in bits of a bmp_t.  Not necessarily a power of two. */
+ 
+-#define BMP_BIT   32
++#define BMP_BIT   64
+ 
+ /* The highest power of two that is strictly less than BMP_BIT.
+  * Initialises the index of a binary search for set bits in a bmp_t.
+  */
+ 
+-#define BMP_SUB   16
++#define BMP_SUB   32
+ 
+ /*****************************************
+  *					 *
diff --git a/pkgs/by-name/cr/crc-reveng/do_not_hardcode_gcc_in_makefile.patch b/pkgs/by-name/cr/crc-reveng/do_not_hardcode_gcc_in_makefile.patch
new file mode 100644
index 000000000000..0b3b757b2da2
--- /dev/null
+++ b/pkgs/by-name/cr/crc-reveng/do_not_hardcode_gcc_in_makefile.patch
@@ -0,0 +1,12 @@
+diff --git a/Makefile b/Makefile
+index b70c562..b50808d 100755
+--- a/Makefile
++++ b/Makefile
+@@ -24,7 +24,6 @@
+ # The bmptst and pretst invocations are Bourne shell command lines.
+ SHELL = /bin/sh
+ # C compiler and flags.  Adjust to taste.
+-CC = gcc
+ CFLAGS = -O3 -Wall -ansi -fomit-frame-pointer
+ # Binary optimiser
+ STRIP = strip
diff --git a/pkgs/by-name/cr/crc-reveng/no_exe_extension_for_unix.patch b/pkgs/by-name/cr/crc-reveng/no_exe_extension_for_unix.patch
new file mode 100644
index 000000000000..0dce55cc5b1a
--- /dev/null
+++ b/pkgs/by-name/cr/crc-reveng/no_exe_extension_for_unix.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile b/Makefile
+index b70c562..34ed3c0 100755
+--- a/Makefile
++++ b/Makefile
+@@ -34,7 +34,7 @@ RM = rm
+ TOUCH = touch
+ FALSE = false
+ # Executable extension
+-EXT = .exe
++EXT =
+ 
+ # Target executable
+ EXE = reveng
diff --git a/pkgs/by-name/cr/crc-reveng/package.nix b/pkgs/by-name/cr/crc-reveng/package.nix
new file mode 100644
index 000000000000..da2d0a6a1054
--- /dev/null
+++ b/pkgs/by-name/cr/crc-reveng/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  fetchzip,
+  lib,
+  versionCheckHook,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  name = "crc-reveng";
+  version = "3.0.6";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/reveng/${finalAttrs.version}/reveng-${finalAttrs.version}.tar.gz";
+    hash = "sha256-j/+snFczF0GP492ABvyn/ZIc1JNerD9KJqnfnGA1lak=";
+  };
+
+  # Upstream has modified versioned releases to replace prebuilt binaries
+  # in the past. As we don’t care about the upstream builds, delete the `bin`
+  # directory so that changes there won’t affect the source hash.
+  # See: <https://github.com/NixOS/nixpkgs/pull/375220#issuecomment-3961416281>
+  postFetch = ''
+    rm bin
+  '';
+
+  patches = [
+    ./no_exe_extension_for_unix.patch
+    ./do_not_hardcode_gcc_in_makefile.patch
+  ]
+  ++ (if stdenv.hostPlatform.is64bit then [ ./configure_for_64_bit_system.patch ] else [ ]);
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D reveng -t $out/bin
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-h";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Arbitrary-precision CRC calculator and algorithm finder";
+    longDescription = ''
+      CRC RevEng is a portable, arbitrary-precision CRC calculator and algorithm finder.
+      It calculates CRCs using any of the 113 preset algorithms, or a user-specified algorithm to any width.
+      It calculates reversed CRCs to give the bit pattern that produces a desired forward CRC.
+      CRC RevEng also reverse-engineers any CRC algorithm from sufficient correctly formatted message-CRC pairs and optional known parameters.
+      It comprises powerful input interpretation options. Compliant with Ross Williams' Rocksoft(tm) model of parametrised CRC algorithms.
+    '';
+    homepage = "https://reveng.sourceforge.io/";
+    downloadPage = "https://sourceforge.net/projects/reveng/files/";
+    license = lib.licenses.gpl3Plus;
+    changelog = "https://reveng.sourceforge.io/changes.htm";
+    maintainers = with lib.maintainers; [
+      acuteaangle
+    ];
+    mainProgram = "reveng";
+  };
+})
