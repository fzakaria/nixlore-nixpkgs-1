From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/67] Avoid top-level `with ...;` in pkgs/development/tools/google-app-engine-go-sdk/default.nix
Date: Tue, 19 Mar 2024 23:08:02 +0000
Message-ID: <297289.patch.b36eb1c0dd7a@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/b36eb1c0dd7abcd4f96b571cb1f997c2b6f564c3
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/google-app-engine-go-sdk/default.nix            | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/google-app-engine-go-sdk/default.nix b/pkgs/development/tools/google-app-engine-go-sdk/default.nix
index 1230ac606ecf..cbfe98b2da1f 100644
--- a/pkgs/development/tools/google-app-engine-go-sdk/default.nix
+++ b/pkgs/development/tools/google-app-engine-go-sdk/default.nix
@@ -1,6 +1,10 @@
 { lib, stdenv, fetchzip, python3Packages, makeWrapper }:
 
-with python3Packages;
+let
+  inherit (lib) licenses maintainers platforms sourceTypes;
+
+  inherit (python3Packages) cffi cryptography pyopenssl python;
+in
 
 stdenv.mkDerivation rec {
   pname = "google-app-engine-go-sdk";
@@ -32,7 +36,7 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Google App Engine SDK for Go";
     version = version;
     homepage = "https://cloud.google.com/appengine/docs/go/";
