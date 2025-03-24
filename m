From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] granian: 1.7.0 -> 2.2.0
Date: Mon, 24 Mar 2025 22:10:16 +0000
Message-ID: <392890.patch.e82086eaa183@nixpkgs.nixlore.dev>
In-Reply-To: <392890@nixpkgs.nixlore.dev>
References: <392890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392890/commits/e82086eaa183cc91b9b47de9cf92e296cecacfbd
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/granian/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/granian/package.nix b/pkgs/by-name/gr/granian/package.nix
index 4ed069e3a31c..4b6ba09179f1 100644
--- a/pkgs/by-name/gr/granian/package.nix
+++ b/pkgs/by-name/gr/granian/package.nix
@@ -4,24 +4,25 @@
   rustPlatform,
   python3Packages,
   libiconv,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "granian";
-  version = "1.7.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "emmett-framework";
     repo = "granian";
     rev = "v${version}";
-    hash = "sha256-OjyDwfp0d779oFQ7wUdR1eRPP35kcJa3wIdcYGrGGME=";
+    hash = "sha256-YQ9+PcKXtSc+wdvhgDfSAfcv/y53oqcrPCEI9dDKFa0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-jAjHvVyFhGGE/OwfusUE/GdrNrEgvh48lmC5tla4lhI=";
+    hash = "sha256-XJ61+u5aGQis6YkfASD+WJHEKDBL+2ImqCAuQmm3A/g=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -38,6 +39,8 @@ python3Packages.buildPythonApplication rec {
     python3Packages.click
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Rust HTTP server for Python ASGI/WSGI/RSGI applications";
     homepage = "https://github.com/emmett-framework/granian";
