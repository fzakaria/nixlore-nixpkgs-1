From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] use fetchzip
Date: Wed, 14 Feb 2024 13:14:16 +0000
Message-ID: <288786.patch.5707bef9e09b@nixpkgs.nixlore.dev>
In-Reply-To: <288786@nixpkgs.nixlore.dev>
References: <288786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288786/commits/5707bef9e09bed1d61d7bb8a282ff7b923ae9636
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ninja_utils/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ninja_utils/default.nix b/pkgs/development/ocaml-modules/ninja_utils/default.nix
index dc358225d8ba..914a3a828d10 100644
--- a/pkgs/development/ocaml-modules/ninja_utils/default.nix
+++ b/pkgs/development/ocaml-modules/ninja_utils/default.nix
@@ -1,12 +1,12 @@
-{ lib, fetchurl, buildDunePackage, re }:
+{ lib, fetchzip, buildDunePackage, re }:
 
 buildDunePackage rec {
   pname = "ninja_utils";
   version = "0.9.0";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://github.com/CatalaLang/ninja_utils/archive/refs/tags/${version}.tar.gz";
-    hash = "sha256-ZYxSrTA6BUN3OEDq4sLv9bMAgsL6z97GpGFG5w96OvY=";
+    hash = "sha256-VSj1IXfczoI3lSAtOqQPIqsxX+HgyxKzlssKd7By/Lo=";
   };
 
   propagatedBuildInputs = [ re ];
