From: =?utf-8?q?Christian_L=C3=BCtke_Stetzkamp?= <cls@tessitura.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netavark: 1.7.0 -> 1.13.1
Date: Tue, 10 Dec 2024 15:35:07 +0000
Message-ID: <363955.patch.7dd9e458de19@nixpkgs.nixlore.dev>
In-Reply-To: <363955@nixpkgs.nixlore.dev>
References: <363955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363955/commits/7dd9e458de19f0c256864cd8288bd8bf6f7af630
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netavark/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/netavark/package.nix b/pkgs/by-name/ne/netavark/package.nix
index f1a0aafe0f2c..0439a2ca7598 100644
--- a/pkgs/by-name/ne/netavark/package.nix
+++ b/pkgs/by-name/ne/netavark/package.nix
@@ -5,22 +5,23 @@
 , mandown
 , protobuf
 , nixosTests
+, go-md2man
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "netavark";
-  version = "1.7.0";
+  version = "1.13.1";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-amvy8sR2gpTYU7wcfkFeYyaTvrhZC558zidNdHwxqaI=";
+    hash = "sha256-Vz2/Y8o6fiVdLElgytUqLfa1oK/kyu1+dks4aiDHMAY=";
   };
 
-  cargoHash = "sha256-v8djyU+MvBmg929oFVPZlRPtj7zK8eZg3/KmCsFNWpw=";
+  cargoHash = "sha256-8qDeOY4yfDE7YX06W3QKSOws+F53XM8M3dclEbYMRsI=";
 
-  nativeBuildInputs = [ installShellFiles mandown protobuf ];
+  nativeBuildInputs = [ installShellFiles mandown protobuf go-md2man ];
 
   postBuild = ''
     make -C docs netavark.1
