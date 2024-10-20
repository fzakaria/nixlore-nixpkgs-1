From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] isc-cron: fix substituteAll usage
Date: Sun, 20 Oct 2024 15:33:57 +0000
Message-ID: <350039.patch.8a9b8cd39e28@nixpkgs.nixlore.dev>
In-Reply-To: <350039@nixpkgs.nixlore.dev>
References: <350039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350039/commits/8a9b8cd39e28342b0f051ec139f96b3ab2df7233
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isc-cron/0000-nixpkgs-specific.diff | 4 ++--
 pkgs/by-name/is/isc-cron/package.nix                | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/is/isc-cron/0000-nixpkgs-specific.diff b/pkgs/by-name/is/isc-cron/0000-nixpkgs-specific.diff
index 0bf0a9bd6177..9bf9f89ddee2 100644
--- a/pkgs/by-name/is/isc-cron/0000-nixpkgs-specific.diff
+++ b/pkgs/by-name/is/isc-cron/0000-nixpkgs-specific.diff
@@ -35,10 +35,10 @@ diff -Naur cron-old/pathnames.h cron-new/pathnames.h
 +#define _PATH_SENDMAIL "@sendmailPath@"
 +
 +#undef _PATH_VI
-+#define _PATH_VI "@VIPATH@"
++#define _PATH_VI "@viPath@"
 +
 +#undef _PATH_DEFPATH
-+#define _PATH_DEFPATH "@DEFPATH@"
++#define _PATH_DEFPATH "@defPath@"
 +
 +/* Nixpkgs-specific patch end */
 +
diff --git a/pkgs/by-name/is/isc-cron/package.nix b/pkgs/by-name/is/isc-cron/package.nix
index b52086fca473..61633c6c9c88 100644
--- a/pkgs/by-name/is/isc-cron/package.nix
+++ b/pkgs/by-name/is/isc-cron/package.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
     (substituteAll {
       src = ./0000-nixpkgs-specific.diff;
       inherit sendmailPath;
-      VIPATH = lib.getExe' vim "vim";
-      DEFPATH = lib.concatStringsSep ":" [
+      viPath = lib.getExe' vim "vim";
+      defPath = lib.concatStringsSep ":" [
         "/run/wrappers/bin"
         "/nix/var/nix/profiles/default/bin"
         "/run/current-system/sw/bin"
