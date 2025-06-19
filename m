From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blackmagic-desktop-video: 14.4.1 -> 15.0
Date: Thu, 19 Jun 2025 11:13:30 +0000
Message-ID: <418135.patch.fc34ce8f3352@nixpkgs.nixlore.dev>
In-Reply-To: <418135@nixpkgs.nixlore.dev>
References: <418135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418135/commits/fc34ce8f3352a61fadd57d2df846d6fdec071529
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bl/blackmagic-desktop-video/package.nix   |  4 +--
 .../decklink/02-rename-timer-delete.patch     | 26 -------------------
 pkgs/os-specific/linux/decklink/default.nix   | 15 -----------
 3 files changed, 2 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/decklink/02-rename-timer-delete.patch

diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
index 96d463d88ad3..6efcde582213 100644
--- a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
+++ b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
@@ -14,7 +14,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "blackmagic-desktop-video";
-  version = "14.4.1";
+  version = "15.0";
 
   buildInputs = [
     autoPatchelfHook
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
       {
         outputHashMode = "recursive";
         outputHashAlgo = "sha256";
-        outputHash = "sha256-qh305s7u1yurv58TZnlONgDmWT4RXG3fXTfun382HAs=";
+        outputHash = "sha256-+89enkB+Lxuzpkwwfy0y1NajNqx6QQfeVVrak4LgawQ=";
 
         impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
diff --git a/pkgs/os-specific/linux/decklink/02-rename-timer-delete.patch b/pkgs/os-specific/linux/decklink/02-rename-timer-delete.patch
deleted file mode 100644
index 3535f8b9af09..000000000000
--- a/pkgs/os-specific/linux/decklink/02-rename-timer-delete.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/blackmagic-io-14.4.1a4/bm_util.c b/blackmagic-io-14.4.1a4/bm_util.c
-index 66751cb..bf9723c 100644
---- a/blackmagic-io-14.4.1a4/bm_util.c
-+++ b/blackmagic-io-14.4.1a4/bm_util.c
-@@ -471,10 +471,10 @@ void bm_timer_free(bm_timer_t* timer)
- {
- #if KERNEL_VERSION_OR_LATER(4, 15, 0)
- 	struct bm_timer_wrapper* timer_wrapper = container_of(timer, struct bm_timer_wrapper, timer);
--	del_timer(timer);
-+	timer_delete(timer);
- 	bm_kfree(timer_wrapper);
- #else
--	del_timer(timer);
-+	timer_delete(timer);
- 	bm_kfree(timer);
- #endif
- }
-@@ -491,7 +491,7 @@ void bm_timer_expire_at(bm_timer_t* timer, uint64_t ns)
- 
- void bm_timer_cancel(bm_timer_t* timer)
- {
--	del_timer_sync(timer);
-+	timer_delete_sync(timer);
- }
- 
- // Event waiting
diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
index 0cc6f0762985..5cb0d8ad6991 100644
--- a/pkgs/os-specific/linux/decklink/default.nix
+++ b/pkgs/os-specific/linux/decklink/default.nix
@@ -3,7 +3,6 @@
   lib,
   blackmagic-desktop-video,
   kernel,
-  fetchpatch,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "decklink";
@@ -13,20 +12,6 @@ stdenv.mkDerivation (finalAttrs: {
   # See pkgs/by-name/bl/blackmagic-desktop-video/package.nix for more.
   inherit (blackmagic-desktop-video) src version;
 
-  patches =
-    (lib.optionals (lib.versionAtLeast kernel.modDirVersion "6.13") [
-      # needed for version 14.4.x to build for kernel 6.13
-      (fetchpatch {
-        name = "01-update-makefiles";
-        url = "https://aur.archlinux.org/cgit/aur.git/plain/01-update-makefiles.patch?h=decklink";
-        hash = "sha256-l3iu0fG/QJMdGI/WSlNn+qjF4nK25JxoiwhPrMGTqE4=";
-      })
-    ])
-    ++ (lib.optionals (lib.versionAtLeast kernel.modDirVersion "6.15") [
-      # needed for version 14.4.x to build for kernel 6.15
-      ./02-rename-timer-delete.patch
-    ]);
-
   KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
   INSTALL_MOD_PATH = placeholder "out";
 
