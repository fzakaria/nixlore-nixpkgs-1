From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] stdoutisatty: add passthru.tests.ls-color
Date: Mon, 30 Sep 2024 17:40:05 +0000
Message-ID: <345558.patch.75bb1853638c@nixpkgs.nixlore.dev>
In-Reply-To: <345558@nixpkgs.nixlore.dev>
References: <345558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345558/commits/75bb1853638cacc23163bbf19eb679d82e8ae0ff
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stdoutisatty/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/st/stdoutisatty/package.nix b/pkgs/by-name/st/stdoutisatty/package.nix
index 3b2a7eaff7c2..c45e87f3efe4 100644
--- a/pkgs/by-name/st/stdoutisatty/package.nix
+++ b/pkgs/by-name/st/stdoutisatty/package.nix
@@ -5,6 +5,7 @@
   cmake,
   makeBinaryWrapper,
   nix-update-script,
+  runCommand,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,6 +32,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests = {
+      ls-color = runCommand "${finalAttrs.pname}-ls-color" { } ''
+        set -x
+        mkdir somedir
+        ln -s somedir somelink
+
+        color_auto=$(ls -1 --color=auto)
+        color_always=$(ls -1 --color=always)
+
+        ${finalAttrs.finalPackage}/bin/${finalAttrs.meta.mainProgram} \
+          ls -1 --color=auto > $out
+
+        [[ "$(cat $out)" == "$color_always" ]]
+        [[ "$(cat $out)" != "$color_auto" ]]
+        set +x
+      '';
+    };
   };
 
   meta = {
