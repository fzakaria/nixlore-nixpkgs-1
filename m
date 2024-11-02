From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] goku: refactor `installPhase`
Date: Sat, 02 Nov 2024 14:59:39 +0000
Message-ID: <353144.patch.e68e39d98812@nixpkgs.nixlore.dev>
In-Reply-To: <353144@nixpkgs.nixlore.dev>
References: <353144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353144/commits/e68e39d98812c16625326f8acb077ae3ec7c803a
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/goku/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/darwin/goku/default.nix b/pkgs/os-specific/darwin/goku/default.nix
index e97f1b51e12a..70f76836709d 100644
--- a/pkgs/os-specific/darwin/goku/default.nix
+++ b/pkgs/os-specific/darwin/goku/default.nix
@@ -32,11 +32,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   installPhase = ''
-    chmod +x goku
-    chmod +x gokuw
-    mkdir -p $out/bin
-    cp goku $out/bin
-    cp gokuw $out/bin
+    runHook preInstall
+    mkdir -p "$out/bin"
+    chmod +x {goku,gokuw}
+    cp {goku,gokuw} "$out/bin"
+    runHook postInstall
   '';
 
   meta = {
