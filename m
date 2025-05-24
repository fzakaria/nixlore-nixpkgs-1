From: "Gerardo Doro" <gerrydoro97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openvscode-server: 1.88.1 -> 1.99.3; unbreak
Date: Sat, 24 May 2025 23:04:30 +0000
Message-ID: <410655.patch.1a8b4cb52286@nixpkgs.nixlore.dev>
In-Reply-To: <410655@nixpkgs.nixlore.dev>
References: <410655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410655/commits/1a8b4cb5228658e600ffbad3c3c5dcab93f1be1e
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Herwig Hochleitner <herwig@bendlas.net>
---
 pkgs/servers/openvscode-server/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index 945119f5a86e..e50c2c2b9874 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -206,16 +206,27 @@ stdenv.mkDerivation (finalAttrs: {
         fi
         exit 0
       ' \;
+    ''
+    + ''
+      runHook postConfigure
     '';
 
   buildPhase = ''
+    runHook preBuild
+
     npm run gulp vscode-reh-web-${vsBuildTarget}-min
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out
     cp -R -T ../vscode-reh-web-${vsBuildTarget} $out
     ln -sf ${nodejs}/bin/node $out
+
+    runHook postInstall
   '';
 
   passthru.tests = {
