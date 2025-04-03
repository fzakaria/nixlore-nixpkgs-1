From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-cinnabar: minor cleanup
Date: Thu, 03 Apr 2025 12:39:57 +0000
Message-ID: <395746.patch.4ea634dfd461@nixpkgs.nixlore.dev>
In-Reply-To: <395746@nixpkgs.nixlore.dev>
References: <395746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395746/commits/4ea634dfd461146558746846f83832ec819c7487
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Prefer `tag` over `rev`
- `checkNoDefaultFeatures` defaults to value of
  `buildNoDefaultFeatures`, so remove explicit setting
---
 pkgs/by-name/gi/git-cinnabar/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-cinnabar/package.nix b/pkgs/by-name/gi/git-cinnabar/package.nix
index 73619ecf6df6..af1b84ca6a4a 100644
--- a/pkgs/by-name/gi/git-cinnabar/package.nix
+++ b/pkgs/by-name/gi/git-cinnabar/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "glandium";
     repo = "git-cinnabar";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-RUrklp2hobHKnBZKVvxMGquNSZBG/rVWaD/m+7AWqHo=";
     fetchSubmodules = true;
   };
@@ -47,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Disable automated version-check
   buildNoDefaultFeatures = true;
-  checkNoDefaultFeatures = true;
 
   installPhase = ''
     runHook preInstall
