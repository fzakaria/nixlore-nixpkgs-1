From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wavelog: modernize
Date: Fri, 21 Feb 2025 22:38:00 +0000
Message-ID: <384062.patch.45110f6f7705@nixpkgs.nixlore.dev>
In-Reply-To: <384062@nixpkgs.nixlore.dev>
References: <384062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384062/commits/45110f6f770578d78d6ff81c7a53527825e0d8ff
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/wa/wavelog/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wa/wavelog/package.nix b/pkgs/by-name/wa/wavelog/package.nix
index c7a47eda71dd..3b85e30a60eb 100644
--- a/pkgs/by-name/wa/wavelog/package.nix
+++ b/pkgs/by-name/wa/wavelog/package.nix
@@ -6,14 +6,14 @@
   php,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "wavelog";
   version = "2.0";
 
   src = fetchFromGitHub {
     owner = "wavelog";
-    repo = pname;
-    tag = version;
+    repo = "wavelog";
+    tag = finalAttrs.version;
     hash = "sha256-njolFPtcNzF/AGchJd8BwdJDFPe4+6xgRBi1JKo4r0k=";
   };
 
@@ -23,15 +23,15 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Webbased Amateur Radio Logging Software";
-    license = lib.licenses.mit;
     homepage = "https://www.wavelog.org";
+    downloadPage = "https://github.com/wavelog/wavelog";
+    changelog = "https://github.com/wavelog/wavelog/releases/tag/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
     platforms = php.meta.platforms;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
   };
-}
+})
