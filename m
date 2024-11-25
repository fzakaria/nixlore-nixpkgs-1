From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-mozc: quickfix build
Date: Mon, 25 Nov 2024 14:30:18 +0000
Message-ID: <359012.patch.775ed0c3700f@nixpkgs.nixlore.dev>
In-Reply-To: <359012@nixpkgs.nixlore.dev>
References: <359012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359012/commits/775ed0c3700f145654eb12fa31fa9ab9b7df6f9b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bazel_7` upgrade to 7.3.1+ had a regression breaking `buildBazelPackage { bazel = bazel_7; }`.
See some discussion in https://github.com/NixOS/nixpkgs/pull/355723

`fcitx5-mozc` package should be currently buildable with bazel 6
https://github.com/NixOS/nixpkgs/pull/355723#issuecomment-2478580261
Hopefully by the time it requires 7+ `buildBazelPackage` will be fixed

So let's downgrade bazel for now to 6.x for this package to unblock the 24.11 release

Should fix https://github.com/NixOS/nixpkgs/issues/355852

(cherry picked from commit 186054d27893cb8286fd04eff44e7c9694176421)
---
 pkgs/by-name/fc/fcitx5-mozc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
index 43535fd93545..0e7d0c865e44 100644
--- a/pkgs/by-name/fc/fcitx5-mozc/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mozc/package.nix
@@ -1,5 +1,5 @@
 {
-  bazel_7,
+  bazel_6,
   buildBazelPackage,
   fcitx5,
   fetchFromGitHub,
@@ -41,7 +41,7 @@ buildBazelPackage {
     sed -i -e 's|^\(LINUX_MOZC_SERVER_DIR = \).\+|\1"${mozc}/lib/mozc"|' src/config.bzl
   '';
 
-  bazel = bazel_7;
+  bazel = bazel_6;
   removeRulesCC = false;
   dontAddBazelOpts = true;
 
@@ -62,7 +62,7 @@ buildBazelPackage {
       rm -rf $bazelOut/external/fcitx5
     '';
 
-    sha256 = "sha256-wz2lJckr7Pu4jtoejjFv8LdjVO2+ferrS473M4jc86I=";
+    sha256 = "sha256-rrRp/v1pty7Py80/6I8rVVQvkeY72W+nlixUeYkjp+o=";
   };
 
   preConfigure = ''
