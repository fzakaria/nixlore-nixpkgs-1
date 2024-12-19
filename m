From: "Devin Droddy" <devin.droddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ashell: 0.3.1 -> 0.4.0
Date: Thu, 19 Dec 2024 17:57:51 +0000
Message-ID: <366601.patch.c6f2f8b736c3@nixpkgs.nixlore.dev>
In-Reply-To: <366601@nixpkgs.nixlore.dev>
References: <366601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366601/commits/c6f2f8b736c32514ea8f0665a9b3555ea35a9045
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ashell/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
index 938cec3f7612..f89bd96f66c4 100644
--- a/pkgs/by-name/as/ashell/package.nix
+++ b/pkgs/by-name/as/ashell/package.nix
@@ -12,21 +12,22 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "ashell";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "MalpenZibo";
     repo = "ashell";
     tag = version;
-    hash = "sha256-QZe67kjyHzJkZFoAOQhntYsHvvuM6L1y2wtGYTwizd4=";
+    hash = "sha256-a0yvmAq/4TDe+W1FLeLPSLppX81G6fdAOhzDmDJg3II=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-iFg+xcdb0cMrrxmGr6VvbuD00eVknIlZeB7B7A1l4EI=";
+  cargoHash = "sha256-Vh/+4iApi+03ZmMIDSXc9Mn408v3wC+WlNJsXNcva+Q=";
 
   nativeBuildInputs = [
     pkg-config
     autoPatchelfHook
+    rustPlatform.bindgenHook
   ];
 
   runtimeDependencies = [
@@ -36,7 +37,6 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     libpulseaudio
-    rustPlatform.bindgenHook
     libxkbcommon
     pipewire
   ] ++ runtimeDependencies;
