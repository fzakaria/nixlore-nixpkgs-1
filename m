From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redlib: 0.35.1-unstable-2024-11-27 -> 0.36.0
Date: Thu, 20 Mar 2025 03:54:36 +0000
Message-ID: <391466.patch.cf2f1ad1952d@nixpkgs.nixlore.dev>
In-Reply-To: <391466@nixpkgs.nixlore.dev>
References: <391466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391466/commits/cf2f1ad1952d852c01b339f5dae0651be201ea84
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/redlib-org/redlib/compare/9f6b08cbb2d0f43644a34f5d0210ac32b9add30c...v0.36.0

Changelog: https://github.com/redlib-org/redlib/releases/tag/v0.36.0
---
 pkgs/by-name/re/redlib/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/redlib/package.nix b/pkgs/by-name/re/redlib/package.nix
index ccef1c4376ce..0bcfd5c58d5f 100644
--- a/pkgs/by-name/re/redlib/package.nix
+++ b/pkgs/by-name/re/redlib/package.nix
@@ -9,24 +9,24 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "redlib";
-  version = "0.35.1-unstable-2024-11-27";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner = "redlib-org";
     repo = "redlib";
-    rev = "9f6b08cbb2d0f43644a34f5d0210ac32b9add30c";
-    hash = "sha256-lFvlrVFzMk6igH/h/3TZnkl8SooanVyIRYbSyleb2OU=";
+    tag = "v${version}";
+    hash = "sha256-a+FFQqKXYws8b/iGr49eZMVmKBqacQGvW8P51ybtBSc=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-cqYPxDhIPA45A29Kl3XlF1gd9/EzlyqyFHH69lAju2A=";
+  cargoHash = "sha256-1zPLnkNZvuZS5z9AEJvhyIv+8/y+YhqFcj5Mu7RSqnE=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.Security
   ];
 
   postInstall = ''
-    install -Dm644 contrib/redlib.service $out/lib/systemd/system/redlib.service
+    install -D contrib/redlib.service $out/lib/systemd/system/redlib.service
     substituteInPlace $out/lib/systemd/system/redlib.service \
       --replace-fail "/usr/bin/redlib" "$out/bin/redlib"
   '';
