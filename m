From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] so: 0.4.9 -> 0.4.10
Date: Fri, 23 Aug 2024 21:36:22 +0000
Message-ID: <336874.patch.77debe793e5c@nixpkgs.nixlore.dev>
In-Reply-To: <336874@nixpkgs.nixlore.dev>
References: <336874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336874/commits/77debe793e5ce257c309da0daaf2c67d3c04d687
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/so/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/so/package.nix b/pkgs/by-name/so/so/package.nix
index b6796c6e9493..ce5077932b05 100644
--- a/pkgs/by-name/so/so/package.nix
+++ b/pkgs/by-name/so/so/package.nix
@@ -14,16 +14,18 @@ let
   inherit (darwin.apple_sdk.frameworks) Security;
   self = rustPlatform.buildRustPackage {
     pname = "so";
-    version = "0.4.9";
+    version = "0.4.10";
 
     src = fetchFromGitHub {
+      pname = "so-source";
+      inherit (self) version;
       owner = "samtay";
       repo = "so";
       rev = "v${self.version}";
-      hash = "sha256-4IZNOclQj3ZLE6WRddn99CrV8OoyfkRBXnA4oEyMxv8=";
+      hash = "sha256-25jZEo1C9XF4m9YzDwtecQy468nHyv2wnRuK5oY2siU=";
     };
 
-    cargoHash = "sha256-hHXA/n/HQeBaD4QZ2b6Okw66poBRwNTpQWF0qBhLp/o=";
+    cargoHash = "sha256-F9DNY0jKhH6aQRqlXq6MEMoFa1qtvAdL5lSEsql6gcI=";
 
     nativeBuildInputs = [ pkg-config ];
 
