From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Add requests
Date: Sun, 03 Mar 2024 11:39:48 +0000
Message-ID: <292995.patch.9fb161802346@nixpkgs.nixlore.dev>
In-Reply-To: <292995@nixpkgs.nixlore.dev>
References: <292995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292995/commits/9fb16180234660c738b11acffa07e55a42873bb5
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/freecad/ondsel.nix | 2 ++
 pkgs/top-level/all-packages.nix               | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/freecad/ondsel.nix b/pkgs/applications/graphics/freecad/ondsel.nix
index 46706f080c28..a2dc7912c76f 100644
--- a/pkgs/applications/graphics/freecad/ondsel.nix
+++ b/pkgs/applications/graphics/freecad/ondsel.nix
@@ -7,6 +7,7 @@
 , ninja
 , pkg-config
 , yaml-cpp
+, requests
 }:
 let
   ondsel = freecad.overrideAttrs (finalAttrs: previousAttrs: {
@@ -28,6 +29,7 @@ let
       pkg-config
       gfortran
       yaml-cpp
+      requests
     ];
 
     postPatch = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a4d47667111..b6826ca2fb23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31685,7 +31685,8 @@ with pkgs;
       python
       pyyaml
       scipy
-      shiboken2;
+      shiboken2
+      requests;
   };
 
   ondsel = callPackage ../applications/graphics/freecad/ondsel.nix {};
