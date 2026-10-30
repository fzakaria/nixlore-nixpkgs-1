From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kvmtool: 0-unstable-2026-08-06 -> 0-unstable-2026-12-11
Date: Fri, 30 Oct 2026 15:18:46 +0000
Message-ID: <581013.patch.c9c57efdb6b7@nixpkgs.nixlore.dev>
In-Reply-To: <581013@nixpkgs.nixlore.dev>
References: <581013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581013/commits/c9c57efdb6b7c9e474442925b7da59f58d5e1cc9
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/kv/kvmtool/package.nix           | 17 +++----------
 .../kv/kvmtool/strlcpy-glibc-2.38-fix.patch   | 25 -------------------
 2 files changed, 3 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/kv/kvmtool/strlcpy-glibc-2.38-fix.patch

diff --git a/pkgs/by-name/kv/kvmtool/package.nix b/pkgs/by-name/kv/kvmtool/package.nix
index 664a803c6b59..58336d55a69e 100644
--- a/pkgs/by-name/kv/kvmtool/package.nix
+++ b/pkgs/by-name/kv/kvmtool/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   fetchgit,
-  fetchpatch,
   lib,
   dtc,
 }:
@@ -12,24 +11,14 @@ in
 
 stdenv.mkDerivation {
   pname = "kvmtool";
-  version = "0-unstable-2026-08-06";
+  version = "0-unstable-2026-12-11";
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git";
-    rev = "f67bc0bdae9433a9cfd05e65ea2c1bb6102566d9";
-    hash = "sha256-eVE3lM0Xsv11T9IQ694639rLqvjjaee1Ob60vq3Ho3g=";
+    rev = "9d878d91b34fd091339ef2b3f5166ead6dd93593";
+    hash = "sha256-sFY7gJzfIqvpIRpRQW2cwpTUHFj5RTvxEMgLjtcA23w=";
   };
 
-  patches = [
-    ./strlcpy-glibc-2.38-fix.patch
-    # Fixes FDT_ERR_ALIGNMENT on riscv32; drop once kvmtool has it
-    (fetchpatch {
-      name = "align-fdt-staging-buffer.patch";
-      url = "https://lore.kernel.org/kvm/20261028190531.48302-1-mikatammi@gmail.com/raw";
-      hash = "sha256-RO1Ael0mkxIMA4F2pGKkzhhMz3Bq9faL+VSII03S26Q=";
-    })
-  ];
-
   buildInputs = lib.optionals withLibfdt [ dtc ];
 
   # glibc 2.43 C23 const-preserving strchr/strstr macros
diff --git a/pkgs/by-name/kv/kvmtool/strlcpy-glibc-2.38-fix.patch b/pkgs/by-name/kv/kvmtool/strlcpy-glibc-2.38-fix.patch
deleted file mode 100644
index 457f8e3cff58..000000000000
--- a/pkgs/by-name/kv/kvmtool/strlcpy-glibc-2.38-fix.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-Manually tell the compiler that strlcpy exists. The `try-build` function seems
-somewhat broken, i.e. any code that I try to pass to it doesn't link because of an
-"undefined reference to main" error (and some more quoting issues with newlines being
-swalloed).
-
-Because both musl and glibc seemt o support strlcpy nowadays, I decided to just skip the
-possibly broken feature-check and hardcode that it exists.
-
-diff --git a/Makefile b/Makefile
-index ed2414b..37be9cd 100644
---- a/Makefile
-+++ b/Makefile
-@@ -239,10 +239,8 @@ endif
- # On a given system, some libs may link statically, some may not; so, check
- # both and only build those that link!
- 
--ifeq ($(call try-build,$(SOURCE_STRLCPY),$(CFLAGS),$(LDFLAGS)),y)
--	CFLAGS_DYNOPT	+= -DHAVE_STRLCPY
--	CFLAGS_STATOPT	+= -DHAVE_STRLCPY
--endif
-+CFLAGS_DYNOPT	+= -DHAVE_STRLCPY
-+CFLAGS_STATOPT	+= -DHAVE_STRLCPY
- 
- ifeq ($(call try-build,$(SOURCE_BFD),$(CFLAGS),$(LDFLAGS) -lbfd -static),y)
- 	CFLAGS_STATOPT	+= -DCONFIG_HAS_BFD
