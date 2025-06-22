From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gn_2233: init
Date: Sun, 22 Jun 2025 17:37:38 +0000
Message-ID: <419048.patch.a4a1a0c1348c@nixpkgs.nixlore.dev>
In-Reply-To: <419048@nixpkgs.nixlore.dev>
References: <419048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419048/commits/a4a1a0c1348c410c39542b7bd6b7e73793f42e80
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Init as new variant of gn because the current version is too old for
signal-desktop's webrtc fork and we don't want to update gn on stable.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/gn/gn/2233.nix     | 10 ++++++++++
 pkgs/by-name/gn/gn/generic.nix  |  5 ++++-
 pkgs/top-level/all-packages.nix |  2 ++
 3 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/gn/gn/2233.nix

diff --git a/pkgs/by-name/gn/gn/2233.nix b/pkgs/by-name/gn/gn/2233.nix
new file mode 100644
index 000000000000..330446152fb8
--- /dev/null
+++ b/pkgs/by-name/gn/gn/2233.nix
@@ -0,0 +1,10 @@
+{ callPackage, ... }@args:
+
+# Do not update this pinned version!
+# Update ./package.nix instead or init an entirely new version based on this.
+callPackage ./generic.nix args {
+  rev = "85cc21e94af590a267c1c7a47020d9b420f8a033";
+  revNum = "2233";
+  version = "2025-04-28";
+  sha256 = "sha256-+nKP2hBUKIqdNfDz1vGggXSdCuttOt0GwyGUQ3Z1ZHI=";
+}
diff --git a/pkgs/by-name/gn/gn/generic.nix b/pkgs/by-name/gn/gn/generic.nix
index ca28240fa705..2e89dbe95ed8 100644
--- a/pkgs/by-name/gn/gn/generic.nix
+++ b/pkgs/by-name/gn/gn/generic.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation {
     inherit rev sha256;
   };
 
-  patches = [
+  patches = lib.optionals (lib.versionOlder revNum "2233") [
     (fetchpatch {
       name = "LFS64.patch";
       url = "https://gn.googlesource.com/gn/+/b5ff50936a726ff3c8d4dfe2a0ae120e6ce1350d%5E%21/?format=TEXT";
@@ -58,6 +58,9 @@ stdenv.mkDerivation {
   ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
+  # Relax hardening as otherwise gn unstable 2024-06-06 and later fail with:
+  # cc1plus: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
+  ${if (lib.versionAtLeast revNum "2233") then "hardeningDisable" else null} = [ "format" ];
 
   buildPhase = ''
     python build/gen.py --no-last-commit-position
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0439f3ba3a75..50cf1a6379a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7398,6 +7398,8 @@ with pkgs;
 
   m4 = gnum4;
 
+  gn_2233 = callPackage ../by-name/gn/gn/2233.nix { };
+
   gnumake = callPackage ../development/tools/build-managers/gnumake { };
   gradle-packages = import ../development/tools/build-managers/gradle {
     inherit
