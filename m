From: "AmanSe" <amansetiarjp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] game-rs: 0.2.0 -> 5
Date: Sun, 18 May 2025 12:08:57 +0000
Message-ID: <408360.patch.e34cf51ccc6b@nixpkgs.nixlore.dev>
In-Reply-To: <408360@nixpkgs.nixlore.dev>
References: <408360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408360/commits/e34cf51ccc6bbf75883326f8420d6c5f583f6cfb
X-GitHub-Login: Amanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/game-rs/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ga/game-rs/package.nix b/pkgs/by-name/ga/game-rs/package.nix
index 2c22af0be73b..58ae136135e4 100644
--- a/pkgs/by-name/ga/game-rs/package.nix
+++ b/pkgs/by-name/ga/game-rs/package.nix
@@ -2,26 +2,24 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  steam-run,
+  umu-launcher,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "game-rs";
-  version = "0.2.0";
+  version = "5";
 
   src = fetchFromGitHub {
     owner = "amanse";
     repo = "game-rs";
-    rev = "v${version}";
-    hash = "sha256-FuZl2yNre5jNSfHqF3tjiGwg5mRKbYer2FOPpLy0OrA=";
+    rev = "z${version}";
+    hash = "sha256-+LQxU4jWBAOk+qHNvGxYXudX5dG6szQt3PiPI41Zxlo=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-klgcHNZ0vwy2iOYpwbdR37++WLAPx1ARNadfYTTqePw=";
+  cargoHash = "sha256-X9dWIeDKy3qLmFwUevN8ZUcwNVtt7Wnecbg7M6zUXFU=";
 
-  buildFeatures = [ "nixos" ];
-
-  propagatedBuildInputs = [ steam-run ];
+  propagatedBuildInputs = [ umu-launcher ];
 
   meta = with lib; {
     description = "Minimal CLI game launcher for linux";
