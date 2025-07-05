From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] rosenpass: use finalAttrs
Date: Sat, 05 Jul 2025 07:58:39 +0000
Message-ID: <422642.patch.1d2888c35585@nixpkgs.nixlore.dev>
In-Reply-To: <422642@nixpkgs.nixlore.dev>
References: <422642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422642/commits/1d2888c35585c6b51595a391c7c10fe61412e5d0
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/rosenpass/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/rosenpass/default.nix b/pkgs/tools/networking/rosenpass/default.nix
index 0326f9df532d..c15381eac3ad 100644
--- a/pkgs/tools/networking/rosenpass/default.nix
+++ b/pkgs/tools/networking/rosenpass/default.nix
@@ -9,14 +9,14 @@
   libsodium,
   pkg-config,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rosenpass";
   version = "0.2.2";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = "v${version}";
+    owner = "rosenpass";
+    repo = "rosenpass";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-fQIeKGyTkFWUV9M1o256G4U1Os5OlVsRZu+5olEkbD4=";
   };
 
@@ -60,4 +60,4 @@ rustPlatform.buildRustPackage rec {
     ];
     mainProgram = "rosenpass";
   };
-}
+})
