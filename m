From: "Tom Dohrmann" <erbse.13@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] emscriptenPackages.bzip2: init
Date: Mon, 29 Jan 2024 16:07:24 +0000
Message-ID: <284792.patch.c625b76f25bc@nixpkgs.nixlore.dev>
In-Reply-To: <284792@nixpkgs.nixlore.dev>
References: <284792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284792/commits/c625b76f25bc282c54a7b0723edea862ee80e866
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emscripten-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index f11d6457492c..3d0fb97b22ab 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -6,6 +6,14 @@ with pkgs;
 # https://github.com/NixOS/nixpkgs/pull/16208
 
 rec {
+  bzip2 = (pkgs.bzip2.override {
+    stdenv = pkgs.emscriptenStdenv;
+  }).overrideDerivation
+    (old: {
+      outputs = [ "out" ];
+      doCheck = false;
+    });
+
   json_c = (pkgs.json_c.override {
     stdenv = pkgs.emscriptenStdenv;
   }).overrideAttrs
