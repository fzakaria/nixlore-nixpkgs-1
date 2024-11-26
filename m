From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diffstat: add a trivial updater
Date: Tue, 26 Nov 2024 06:35:09 +0000
Message-ID: <359198.patch.a10bd6b49a3f@nixpkgs.nixlore.dev>
In-Reply-To: <359198@nixpkgs.nixlore.dev>
References: <359198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359198/commits/a10bd6b49a3f3bd70f78d1da9392425faa19e20f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffstat/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/diffstat/package.nix b/pkgs/by-name/di/diffstat/package.nix
index a853c2b3d43c..aafe1ad1e918 100644
--- a/pkgs/by-name/di/diffstat/package.nix
+++ b/pkgs/by-name/di/diffstat/package.nix
@@ -1,4 +1,4 @@
-{ fetchurl, lib, stdenv, zstd }:
+{ fetchurl, lib, stdenv, zstd, directoryListingUpdater }:
 
 stdenv.mkDerivation rec {
   pname = "diffstat";
@@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ zstd ];
 
+  passthru.updateScript = directoryListingUpdater {
+    url = "https://invisible-island.net/archives/diffstat/";
+  };
+
   meta = with lib; {
     description = "Read output of diff and display a histogram of the changes";
     mainProgram = "diffstat";
