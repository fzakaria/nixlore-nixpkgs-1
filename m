From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] serpl: add versionCheckHook
Date: Tue, 03 Jun 2025 05:25:00 +0000
Message-ID: <413488.patch.e7ba9484b65a@nixpkgs.nixlore.dev>
In-Reply-To: <413488@nixpkgs.nixlore.dev>
References: <413488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413488/commits/e7ba9484b65ac3759768a756ec3d342104d3ef37
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serpl/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/se/serpl/package.nix b/pkgs/by-name/se/serpl/package.nix
index d34f3f35b55d..3fe8d61ac8e8 100644
--- a/pkgs/by-name/se/serpl/package.nix
+++ b/pkgs/by-name/se/serpl/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   ast-grep,
   ripgrep,
+  versionCheckHook,
 }:
 let
   pname = "serpl";
@@ -38,6 +39,13 @@ rustPlatform.buildRustPackage {
       }"
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/serpl";
+  versionCheckProgramArg = "--version";
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
