From: "Travis Whitaker" <pi.boy.travis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc98x: use ghc964 to bootstrap on Darwin
Date: Thu, 21 Mar 2024 04:32:27 +0000
Message-ID: <297616.patch.d201a11d9f9f@nixpkgs.nixlore.dev>
In-Reply-To: <297616@nixpkgs.nixlore.dev>
References: <297616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297616/commits/d201a11d9f9fe70df205f9b2c0b744fc30da44e8
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index b757c630420f..2e6cd1d1f43d 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -298,6 +298,9 @@ in {
           packages.ghc963
         else if stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isLittleEndian then
           packages.ghc963
+        # ghc963Binary.shake broken on MacOS
+        else if stdenv.hostPlatform.isDarwin then
+          packages.ghc964
         else
           packages.ghc963Binary;
       inherit (buildPackages.python3Packages) sphinx;
@@ -316,6 +319,9 @@ in {
           packages.ghc963
         else if stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isLittleEndian then
           packages.ghc963
+        # ghc963Binary.shake broken on MacOS
+        else if stdenv.hostPlatform.isDarwin then
+          packages.ghc964
         else
           packages.ghc963Binary;
       inherit (buildPackages.python3Packages) sphinx;
