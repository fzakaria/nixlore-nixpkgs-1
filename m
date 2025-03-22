From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] alsa-ucm-conf: Use nhlt-dmic-info from alsa-utils-nhlt
Date: Sat, 22 Mar 2025 10:24:46 +0000
Message-ID: <392058.patch.25d1ce5b2f2b@nixpkgs.nixlore.dev>
In-Reply-To: <392058@nixpkgs.nixlore.dev>
References: <392058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392058/commits/25d1ce5b2f2bd582700e44c566ba024fa3073d88
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the nhlt-dmic-info tool was split off from alsa-utils into a
separate package, we can safely refer to it without producing a
circular dependency.
---
 pkgs/by-name/al/alsa-ucm-conf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alsa-ucm-conf/package.nix b/pkgs/by-name/al/alsa-ucm-conf/package.nix
index 8d0098372175..8438fcb53f78 100644
--- a/pkgs/by-name/al/alsa-ucm-conf/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
   stdenvNoCC,
+  alsa-utils-nhlt ? null,
   coreutils,
   kmod ? null,
   alsa-lib,
@@ -25,8 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   executablePkgs = {
-    # circular dependency
-    # alsa-utils = [ "nhlt-dmic-info" ];
+    alsa-utils-nhlt = [ "nhlt-dmic-info" ];
 
     coreutils = [
       "mkdir"
