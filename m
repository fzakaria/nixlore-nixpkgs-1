From: "Daniel Kilimnik" <daniel@neodyme.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-call: add dist to output
Date: Tue, 10 Dec 2024 12:29:37 +0000
Message-ID: <363896.patch.5749d2bb902f@nixpkgs.nixlore.dev>
In-Reply-To: <363896@nixpkgs.nixlore.dev>
References: <363896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363896/commits/5749d2bb902f9e0237b2faced5105f37c56bae6b
X-GitHub-Login: kilimnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/element-call/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
index 1a3b90799c56..0123a954d8f1 100644
--- a/pkgs/by-name/el/element-call/package.nix
+++ b/pkgs/by-name/el/element-call/package.nix
@@ -37,10 +37,18 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     yarnConfigHook
     yarnBuildHook
-    yarnInstallHook
     nodejs
   ];
 
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -r dist/* $out
+
+    runHook postInstall
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/element-hq/element-call";
     description = "Group calls powered by Matrix";
