From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] scion: use finalAttrs
Date: Sat, 05 Jul 2025 07:14:28 +0000
Message-ID: <422630.patch.c9ec396da2a3@nixpkgs.nixlore.dev>
In-Reply-To: <422630@nixpkgs.nixlore.dev>
References: <422630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422630/commits/c9ec396da2a3937a916046b4eed21eaf5fba8194
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scion/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
index 6fd522c04f8b..9e66f15c08fa 100644
--- a/pkgs/by-name/sc/scion/package.nix
+++ b/pkgs/by-name/sc/scion/package.nix
@@ -4,19 +4,15 @@
   fetchFromGitHub,
   nixosTests,
 }:
-let
-  version = "0.12.0";
-in
-
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "scion";
 
-  inherit version;
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "scionproto";
     repo = "scion";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-J51GIQQhS623wFUU5dI/TwT2rkDH69518lpdCLZ/iM0=";
   };
 
@@ -57,4 +53,4 @@ buildGoModule {
       matthewcroughan
     ];
   };
-}
+})
