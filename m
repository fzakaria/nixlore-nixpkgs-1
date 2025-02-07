From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] treewide: fix platform-string comparison
Date: Fri, 07 Feb 2025 06:04:25 +0000
Message-ID: <380005.patch.38adbad830aa@nixpkgs.nixlore.dev>
In-Reply-To: <380005@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005/commits/38adbad830aa1229e860d704e27d256b3fff026a
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`(elaborated platform) == "string"` will always be false. This was
probably intended as `(elaborated platform).system == "string"`.

That said, this should usually be replaced with checking the relevant
boolean attributes, such as `isLinux` or `isDarwin`.
---
 pkgs/development/libraries/opencv/4.x.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index f5e963ed311e..e0b7c50cbcc3 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -628,7 +628,8 @@ effectiveStdenv.mkDerivation {
         withIpp = opencv4.override { enableIpp = true; };
       }
       // optionalAttrs (!enablePython) { pythonEnabled = pythonPackages.opencv4; }
-      // optionalAttrs (effectiveStdenv.buildPlatform != "x86_64-darwin") {
+      # FIXME: should this be `!buildPlatform.isDarwin` ?
+      // optionalAttrs (effectiveStdenv.buildPlatform.system != "x86_64-darwin") {
         opencv4-tests = callPackage ./tests.nix {
           inherit
             enableGStreamer
