From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.melange:_5.0.0_=E2=86=92_5.1.0?=
Date: Sat, 12 Jul 2025 05:00:32 +0000
Message-ID: <424509.patch.227143b0386c@nixpkgs.nixlore.dev>
In-Reply-To: <424509@nixpkgs.nixlore.dev>
References: <424509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424509/commits/227143b0386c60a66034ce184d813edd9980a614
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/melange/default.nix           | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/ocaml/melange/default.nix b/pkgs/development/tools/ocaml/melange/default.nix
index 4e4401fe7681..0578dc0c18fc 100644
--- a/pkgs/development/tools/ocaml/melange/default.nix
+++ b/pkgs/development/tools/ocaml/melange/default.nix
@@ -23,25 +23,25 @@ let
   versionHash =
     if lib.versionAtLeast ocaml.version "5.3" then
       {
-        version = "5.0.0-53";
-        hash = "sha256-ZZ3/TdhEJQ74Q3wJkWqoiONEfV6x77z0Sbr8cAirXbA=";
+        version = "5.1.0-53";
+        hash = "sha256-96rDDzul/v+Dc+IWTNtbOKWUV8rf7HS1ZMK2LQNcpKk=";
       }
     else if lib.versionAtLeast ocaml.version "5.2" then
       {
-        version = "5.0.0-52";
-        hash = "sha256-DyjBiMvnCHufFepk8xHMMmVU+j/yECvV7My4WeAW4WQ=";
+        version = "5.1.0-52";
+        hash = "sha256-EGIInGCo3JADYyE4mLw5Fzkm4OB+V9yi2ayV0lVq3v0=";
       }
     else if lib.versionAtLeast ocaml.version "5.1" then
       {
-        version = "5.0.0-51";
-        hash = "sha256-rPU6pqzEDo5heGkHhMGfwsF8elDohoptNbbZyGcWLKA=";
+        version = "5.1.0-51";
+        hash = "sha256-DIF8vZLEKsFf6m5tl1/T6zqjHyKxDMois2h//tDhsJI=";
       }
     else if lib.versionAtLeast ocaml.version "5.0" then
       throw "melange is not available for OCaml ${ocaml.version}"
     else
       {
-        version = "5.0.0-414";
-        hash = "sha256-07+tEx6b5dUY949VF2K22HqRSoKmvBwnxo7B/Gqb+ro=";
+        version = "5.1.0-414";
+        hash = "sha256-Sv1XyOqCNhICTsXzetXh/zqX/tdTupYZ0Q1nZRLfpe0=";
       };
   version = versionHash.version;
   hash = versionHash.hash;
@@ -58,9 +58,11 @@ buildDunePackage {
     cppo
     makeWrapper
   ];
-  propagatedBuildInputs = [
+  buildInputs = [
     cmdliner
     dune-build-info
+  ];
+  propagatedBuildInputs = [
     menhirLib
     ppxlib
   ];
