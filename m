From: "Daniel Kilimnik" <daniel@neodyme.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-call: add dist to output
Date: Wed, 29 Jan 2025 10:26:25 +0000
Message-ID: <377723.patch.9c2238c63cf6@nixpkgs.nixlore.dev>
In-Reply-To: <377723@nixpkgs.nixlore.dev>
References: <377723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377723/commits/9c2238c63cf6b727ea1c1ca38b241da18d57d95f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5749d2bb902f9e0237b2faced5105f37c56bae6b)
---
 pkgs/by-name/el/element-call/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
index 784df2186338..a7e0b445127d 100644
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
