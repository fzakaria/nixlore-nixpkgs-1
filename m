From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gose: 0.8.0 -> 0.9.0
Date: Mon, 09 Dec 2024 08:42:22 +0000
Message-ID: <363500.patch.1ff5cbc2ca63@nixpkgs.nixlore.dev>
In-Reply-To: <363500@nixpkgs.nixlore.dev>
References: <363500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363500/commits/1ff5cbc2ca635e39ef4303d5dabbde567755b990
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gose/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gose/package.nix b/pkgs/by-name/go/gose/package.nix
index 747d054878e7..af03b23802c9 100644
--- a/pkgs/by-name/go/gose/package.nix
+++ b/pkgs/by-name/go/gose/package.nix
@@ -7,13 +7,12 @@
   lib,
 }:
 let
-  version = "0.8.0";
-  rev = "a1e92b4bcdaf81d5b5e8f3edab60e33549e9009b";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     repo = "gose";
     owner = "stv0g";
-    inherit rev;
+    rev = "refs/tags/v${version}";
     hash = "sha256-Vcp9gMJ296KS8OFOIcWvvYrS+LrOVlN3KN20yJxoo5U=";
   };
 
@@ -51,7 +50,6 @@ buildGoModule {
     "-s"
     "-w"
     "-X main.version=${version}"
-    "-X main.commit=${rev}"
     "-X main.builtBy=Nix"
   ];
 
