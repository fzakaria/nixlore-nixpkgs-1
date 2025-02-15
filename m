From: "Benjamin Esham" <benjamin@esham.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinboard-notes-backup: 1.0.6 -> 1.0.7 and remove jailbreak
Date: Sat, 15 Feb 2025 01:38:10 +0000
Message-ID: <382191.patch.a67c9c886998@nixpkgs.nixlore.dev>
In-Reply-To: <382191@nixpkgs.nixlore.dev>
References: <382191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382191/commits/a67c9c886998af8241cdb389f4f15a4d03b82259
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 pkgs/development/haskell-modules/hackage-packages.nix     | 4 ++--
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5ee0358ab4b8..94e79d504135 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2569,9 +2569,6 @@ self: super: {
   # libfuse3 fails to mount fuse file systems within the build environment
   libfuse3 = dontCheck super.libfuse3;
 
-  # Bogus constraint on tls (<2.0)
-  pinboard-notes-backup = doJailbreak super.pinboard-notes-backup;
-
   # Merged upstream, but never released. Allows both intel and aarch64 darwin to build.
   # https://github.com/vincenthz/hs-gauge/pull/106
   gauge = appendPatch (pkgs.fetchpatch {
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d04f75f1a660..432e16315229 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -238671,8 +238671,8 @@ self: {
      }:
      mkDerivation {
        pname = "pinboard-notes-backup";
-       version = "1.0.6";
-       sha256 = "0yim0ppdnrw0yvy2b00dms0gv0d0fkfcbv33an51i9sb1w458nkx";
+       version = "1.0.7";
+       sha256 = "0mbfp81ak9i7nwnwycd1bhjhhlpwidy2n1n3wbx50snaanmx7v22";
        isLibrary = false;
        isExecutable = true;
        executableHaskellDepends = [
