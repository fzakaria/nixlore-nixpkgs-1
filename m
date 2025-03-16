From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glitchtip: use finalAttrs pattern
Date: Sun, 16 Mar 2025 15:02:32 +0000
Message-ID: <390404.patch.b302315f3fc7@nixpkgs.nixlore.dev>
In-Reply-To: <390404@nixpkgs.nixlore.dev>
References: <390404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390404/commits/b302315f3fc7645a60c9c4a77e7acd2ef8ae019e
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glitchtip/frontend.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gl/glitchtip/frontend.nix b/pkgs/by-name/gl/glitchtip/frontend.nix
index f1e3a6a6a0c5..f17f728f62f8 100644
--- a/pkgs/by-name/gl/glitchtip/frontend.nix
+++ b/pkgs/by-name/gl/glitchtip/frontend.nix
@@ -6,14 +6,14 @@
   moreutils,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "glitchtip-frontend";
   version = "4.2.5";
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "glitchtip-frontend";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-yLpDjHnt8ZwpT+KlmEtXMYgrpnbYlVzJ/MZMELVO/j8=";
   };
 
@@ -44,11 +44,11 @@ buildNpmPackage rec {
   meta = {
     description = "Frontend for GlitchTip";
     homepage = "https://glitchtip.com";
-    changelog = "https://gitlab.com/glitchtip/glitchtip-frontend/-/releases/v${version}";
+    changelog = "https://gitlab.com/glitchtip/glitchtip-frontend/-/releases/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       defelo
       felbinger
     ];
   };
-}
+})
