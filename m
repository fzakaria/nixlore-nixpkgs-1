From: "Lukas Kohler" <lux@ontheblueplanet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Apply suggestions from code review
Date: Thu, 01 Feb 2024 22:44:04 +0000
Message-ID: <285657.patch.8ac146b3c55f@nixpkgs.nixlore.dev>
In-Reply-To: <285657@nixpkgs.nixlore.dev>
References: <285657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285657/commits/8ac146b3c55f193e4c7812dd45e7ee26b2db3ab1
X-GitHub-Login: luxzeitlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/applications/science/medicine/aliza/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/medicine/aliza/default.nix b/pkgs/applications/science/medicine/aliza/default.nix
index e2af3484d97c..e911c994ab45 100644
--- a/pkgs/applications/science/medicine/aliza/default.nix
+++ b/pkgs/applications/science/medicine/aliza/default.nix
@@ -7,14 +7,14 @@
 , qtbase
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "aliza";
   version = "1.9.7";
 
   src = fetchFromGitHub {
     owner = "AlizaMedicalImaging";
     repo = "AlizaMS";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-bambl3NP42KEwh6NPb8jhQlGqaUCSt6QuzUmmBnEAQw=";
   };
 
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
     qtbase
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE:STRING=Release"
     "-DALIZA_QT_VERSION:STRING=5"
