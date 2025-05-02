From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ovencv: fix platform != "x86_64-darwin" check
Date: Fri, 02 May 2025 13:26:44 +0000
Message-ID: <403629.patch.b1d57920baae@nixpkgs.nixlore.dev>
In-Reply-To: <403629@nixpkgs.nixlore.dev>
References: <403629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403629/commits/b1d57920baae758c55b523c8ed4e5337279372bb
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 91143dfb9a35..d8e1d172d890 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -631,7 +631,8 @@ effectiveStdenv.mkDerivation {
         withIpp = opencv4.override { enableIpp = true; };
       }
       // optionalAttrs (!enablePython) { pythonEnabled = pythonPackages.opencv4; }
-      // optionalAttrs (effectiveStdenv.buildPlatform != "x86_64-darwin") {
+      # FIXME: is !(isx86_64 && isDarwin) correct, or should it be more general, like !isDarwin ?
+      // optionalAttrs (with effectiveStdenv.buildPlatform; !(isx86_64 && isDarwin)) {
         opencv4-tests = callPackage ./tests.nix {
           inherit
             enableGStreamer
