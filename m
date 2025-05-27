From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] solarus: add tests
Date: Tue, 27 May 2025 16:22:51 +0000
Message-ID: <411457.patch.909afa88231e@nixpkgs.nixlore.dev>
In-Reply-To: <411457@nixpkgs.nixlore.dev>
References: <411457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411457/commits/909afa88231e88847926509a5e2a0bc671ed8fa5
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/so/solarus/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/so/solarus/package.nix b/pkgs/by-name/so/solarus/package.nix
index ba04f1f8d257..267c16638f71 100644
--- a/pkgs/by-name/so/solarus/package.nix
+++ b/pkgs/by-name/so/solarus/package.nix
@@ -14,6 +14,10 @@
   openal,
   libmodplug,
   libvorbis,
+
+  # tests
+  solarus-quest-editor,
+  solarus-launcher,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -63,6 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_INSTALL_DATADIR" "${placeholder "lib"}/share")
   ];
 
+  passthru.tests = {
+    inherit solarus-quest-editor solarus-launcher;
+  };
+
   meta = {
     description = "Zelda-like ARPG game engine";
     longDescription = ''
