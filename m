From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cli-tips: 0-unstable-2025-02-03 -> 0-unstable-2025-06-13
Date: Fri, 27 Jun 2025 15:21:53 +0000
Message-ID: <420560.patch.05fa4107175f@nixpkgs.nixlore.dev>
In-Reply-To: <420560@nixpkgs.nixlore.dev>
References: <420560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420560/commits/05fa4107175fd712cf4b13083024f80c0db06dae
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cli-tips/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cl/cli-tips/package.nix b/pkgs/by-name/cl/cli-tips/package.nix
index 03951f22319a..df70e999ec21 100644
--- a/pkgs/by-name/cl/cli-tips/package.nix
+++ b/pkgs/by-name/cl/cli-tips/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "cli-tips";
-  version = "0-unstable-2025-02-03";
+  version = "0-unstable-2025-06-13";
 
   src = fetchFromGitHub {
     owner = "cli-stuff";
     repo = "cli-tips";
-    rev = "34e37224b51362003d1c5af2b0b6bc2a02b668d9";
-    hash = "sha256-ZJQGa7gaR76zsdZOVoIf87h2wraFFOuonJEDy6J8ygQ=";
+    rev = "be62dcd3fef8a32166775d90c5538a18bf7fed94";
+    hash = "sha256-irl9TXk+8ME8dXQmsYR13uIlqFyZyUgREXROxeX65VY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -24,16 +24,16 @@ stdenvNoCC.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share
+    mkdir -p $out/share/tips
     install -Dm755 cli-tips.sh $out/bin/cli-tips
-    cp -r translations $out/share
+    cp tips.txt $out/share/tips
 
     runHook postInstall
   '';
 
   postInstall = ''
     wrapProgram $out/bin/cli-tips \
-      --set TIPS_FOLDER "$out/share/translations"
+      --set TIPS_FOLDER "$out/share/tips"
   '';
 
   passthru.updateScript = nix-update-script {
