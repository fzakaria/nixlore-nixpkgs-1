From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nbtscanner: add versionCheckHook
Date: Tue, 03 Dec 2024 10:07:19 +0000
Message-ID: <361407.patch.2187a09269bb@nixpkgs.nixlore.dev>
In-Reply-To: <361407@nixpkgs.nixlore.dev>
References: <361407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361407/commits/2187a09269bb83d08094d78b648dd235506c32cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nbtscanner/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/tools/security/nbtscanner/default.nix b/pkgs/tools/security/nbtscanner/default.nix
index aca8e3daed2b..06e824463106 100644
--- a/pkgs/tools/security/nbtscanner/default.nix
+++ b/pkgs/tools/security/nbtscanner/default.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   Security,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -23,8 +24,20 @@ rustPlatform.buildRustPackage rec {
     ./Cargo.lock.patch
   ];
 
+  postPatch = ''
+    # https://github.com/jonkgrimes/nbtscanner/issues/4
+    substituteInPlace src/main.rs \
+      --replace-fail '.version("0.1")' '.version("${version}")'
+  '';
+
   buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "--version" ];
+
   meta = with lib; {
     description = "NetBIOS scanner written in Rust";
     homepage = "https://github.com/jonkgrimes/nbtscanner";
