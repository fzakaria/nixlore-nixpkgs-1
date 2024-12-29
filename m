From: "yadokani389" <yadokani389@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weylus: fix build on gcc14
Date: Sun, 29 Dec 2024 16:01:48 +0000
Message-ID: <369166.patch.910e728fb859@nixpkgs.nixlore.dev>
In-Reply-To: <369166@nixpkgs.nixlore.dev>
References: <369166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369166/commits/910e728fb859f782c7d0a32d436861b0d3510228
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/weylus/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
index 264f34a8fe42..3aa61ec06d30 100644
--- a/pkgs/applications/graphics/weylus/default.nix
+++ b/pkgs/applications/graphics/weylus/default.nix
@@ -104,6 +104,12 @@ rustPlatform.buildRustPackage rec {
     install -vDm755 weylus.desktop $out/share/applications/weylus.desktop
   '';
 
+  env = {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-incompatible-pointer-types"
+    ];
+  };
+
   meta = with lib; {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Use your tablet as graphic tablet/touch screen on your computer";
