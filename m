From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_mdbook-epub:_unstable-2022-12-25_=E2=86=92_0.4.37?=
Date: Sat, 06 Apr 2024 00:27:01 +0000
Message-ID: <301959.patch.7db787d926e1@nixpkgs.nixlore.dev>
In-Reply-To: <301959@nixpkgs.nixlore.dev>
References: <301959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301959/commits/7db787d926e14ecdb7eeb39cb9e6521bc233c2bb
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mdbook-epub/default.nix | 28 ++++++++-----------------
 pkgs/top-level/all-packages.nix         |  2 +-
 2 files changed, 10 insertions(+), 20 deletions(-)

diff --git a/pkgs/tools/text/mdbook-epub/default.nix b/pkgs/tools/text/mdbook-epub/default.nix
index 16e3bff73443..0cf4e7eb8a32 100644
--- a/pkgs/tools/text/mdbook-epub/default.nix
+++ b/pkgs/tools/text/mdbook-epub/default.nix
@@ -2,34 +2,24 @@
 , stdenv
 , rustPlatform
 , fetchFromGitHub
-, pkg-config
-, bzip2
-, CoreServices
+, Security
 }:
 
-let
+rustPlatform.buildRustPackage rec {
   pname = "mdbook-epub";
-  version = "unstable-2022-12-25";
-in rustPlatform.buildRustPackage {
-  inherit pname version;
+  version = "0.4.37";
 
   src = fetchFromGitHub {
     owner = "michael-f-bryan";
-    repo = pname;
-    rev = "2e1e48d0d1a1b4c1b0f866267e6666b41c598225";
-    hash = "sha256-wjn/7dv/Z2OmwvH/XaEeCz/JOvJWlMJ60q5qozzOEWY=";
+    repo = "mdbook-epub";
+    rev = "refs/tags/${version}";
+    hash = "sha256-ddWClkeGabvqteVUtuwy4pWZGnarrKrIbuPEe62m6es=";
   };
 
-  cargoHash = "sha256-4oSpQUYJDK0srABZMwJ8x8jv6DOnLShXSnjLjf8c9Ac=";
+  cargoHash = "sha256-cJS9HgbnLYXkZrAyGNEeu6q+znH+7cj8CUGIbTCbB9Y=";
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    bzip2
-  ] ++ lib.optionals stdenv.isDarwin [
-    CoreServices
+  buildInputs = lib.optionals stdenv.isDarwin [
+    Security
   ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9629737b55dc..bb10580fbf73 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9993,7 +9993,7 @@ with pkgs;
   mdbook-emojicodes = callPackage ../tools/text/mdbook-emojicodes { };
 
   mdbook-epub = callPackage ../tools/text/mdbook-epub {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
+    inherit (darwin.apple_sdk.frameworks) Security;
   };
 
   mdbook-cmdrun = callPackage ../tools/text/mdbook-cmdrun { };
