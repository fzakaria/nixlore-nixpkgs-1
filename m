From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wtfutil: fix wtfutil --version
Date: Sat, 01 Mar 2025 17:08:43 +0000
Message-ID: <386150.patch.9b301c5b1ba0@nixpkgs.nixlore.dev>
In-Reply-To: <386150@nixpkgs.nixlore.dev>
References: <386150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386150/commits/9b301c5b1ba08b022ef3caf5443957b319ccf5f4
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtfutil/package.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wt/wtfutil/package.nix b/pkgs/by-name/wt/wtfutil/package.nix
index 0713eb96a996..d4f638264b13 100644
--- a/pkgs/by-name/wt/wtfutil/package.nix
+++ b/pkgs/by-name/wt/wtfutil/package.nix
@@ -1,9 +1,12 @@
 {
+  lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
-  lib,
   makeWrapper,
   ncurses,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -25,18 +28,28 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${version}"
   ];
 
   subPackages = [ "." ];
 
   nativeBuildInputs = [ makeWrapper ];
 
+  postPatch = ''
+    substituteInPlace flags/flags.go --replace-fail 'version := "dev"' 'version := "v${version}"'
+  '';
+
   postInstall = ''
     mv "$out/bin/wtf" "$out/bin/wtfutil"
     wrapProgram "$out/bin/wtfutil" --prefix PATH : "${ncurses.dev}/bin"
   '';
 
+  doInstallCheck = true;
+  # Darwin Error: mkdir /var/empty: file exists
+  nativeInstallCheckInputs = lib.optional (!stdenv.hostPlatform.isDarwin) [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Personal information dashboard for your terminal";
     homepage = "https://wtfutil.com/";
