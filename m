From: "lizzie" <lizzie@noreply.codeberg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdf: 0.2.0 -> 0.3.0
Date: Fri, 28 Mar 2025 08:11:46 +0000
Message-ID: <393925.patch.c426df912632@nixpkgs.nixlore.dev>
In-Reply-To: <393925@nixpkgs.nixlore.dev>
References: <393925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393925/commits/c426df912632fbb2215bed5069260b0105598a68
X-GitHub-Login: lizziemeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdf/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
index 26514d2d1305..f098900c8ec5 100644
--- a/pkgs/by-name/td/tdf/package.nix
+++ b/pkgs/by-name/td/tdf/package.nix
@@ -5,29 +5,29 @@
   pkg-config,
   cairo,
   glib,
-  poppler,
 }:
-
 rustPlatform.buildRustPackage {
   pname = "tdf";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "itsjunetime";
     repo = "tdf";
     fetchSubmodules = true;
-    rev = "a2b728fae3c5b0addfa64e8d3e44eac6fd50f1d9";
-    hash = "sha256-0as/tKw0nKkZn+5q5PlKwK+LZK0xWXDAdiD3valVjBs=";
+    rev = "70b458207a79f565ae6f1fdd08d8861c94c67af2";
+    hash = "sha256-YYsMLvhkLz1DNH4fhh1WZgEZr3eoy/7Oyz9hTw0jNaY=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-krIPfi4SM4uCw7NLauudwh1tgAaB8enDWnMC5X16n48=";
+  cargoHash = "sha256-/Mr19iXVjuzzC9rIRk8nQP5jkDSMAgspNwwketO5v24=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
   buildInputs = [
     cairo
     glib
-    poppler
   ];
 
   strictDeps = true;
