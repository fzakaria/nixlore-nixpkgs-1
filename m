From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rustpython: unmark as broken on x86_64-darwin
Date: Mon, 30 Dec 2024 21:30:05 +0000
Message-ID: <369498.patch.8d1796dfc766@nixpkgs.nixlore.dev>
In-Reply-To: <369498@nixpkgs.nixlore.dev>
References: <369498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369498/commits/8d1796dfc766fb73252d662f6ada9ffdd82d732d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustpython/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ru/rustpython/package.nix b/pkgs/by-name/ru/rustpython/package.nix
index 6da99e7504c8..d7e0c1778159 100644
--- a/pkgs/by-name/ru/rustpython/package.nix
+++ b/pkgs/by-name/ru/rustpython/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitHub,
   python3,
@@ -40,7 +39,6 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Python 3 interpreter in written Rust";
     homepage = "https://rustpython.github.io";
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ prusnak ];
     mainProgram = "rustpython";
