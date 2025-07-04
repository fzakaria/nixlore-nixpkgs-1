From: "tsandrini" <t@tsandrini.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mktxp: add runtime dependency `which`
Date: Fri, 04 Jul 2025 23:14:31 +0000
Message-ID: <422550.patch.976a4973770e@nixpkgs.nixlore.dev>
In-Reply-To: <422550@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550/commits/976a4973770e8617d20c169c0fb1b1f8463c6a33
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mktxp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mk/mktxp/package.nix b/pkgs/by-name/mk/mktxp/package.nix
index 3c2c4855bb8e..398e173ccc21 100644
--- a/pkgs/by-name/mk/mktxp/package.nix
+++ b/pkgs/by-name/mk/mktxp/package.nix
@@ -2,6 +2,8 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  makeWrapper,
+  which,
 }:
 let
   version = "1.2.14";
@@ -21,6 +23,7 @@ python3Packages.buildPythonApplication {
   nativeBuildInputs = with python3Packages; [
     pypaInstallHook
     setuptoolsBuildHook
+    makeWrapper
   ];
 
   dependencies = with python3Packages; [
@@ -35,6 +38,11 @@ python3Packages.buildPythonApplication {
     pyyaml
   ];
 
+  postFixup = ''
+    wrapProgram "$out/bin/mktxp" \
+      --prefix PATH : ${lib.makeBinPath [ which ]}
+  '';
+
   meta = {
     homepage = "https://github.com/akpw/mktxp";
     changelog = "https://github.com/akpw/mktxp/releases/tag/v${version}";
