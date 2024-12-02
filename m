From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] naabu: add versionCheckHook
Date: Mon, 02 Dec 2024 20:58:32 +0000
Message-ID: <361214.patch.48c57334ef26@nixpkgs.nixlore.dev>
In-Reply-To: <361214@nixpkgs.nixlore.dev>
References: <361214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361214/commits/48c57334ef2612eacd93c1b9fd571d74afd59c56
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naabu/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/na/naabu/package.nix b/pkgs/by-name/na/naabu/package.nix
index 83f2d69319b9..fed5d02f7a9a 100644
--- a/pkgs/by-name/na/naabu/package.nix
+++ b/pkgs/by-name/na/naabu/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   libpcap,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -20,6 +21,8 @@ buildGoModule rec {
 
   buildInputs = [ libpcap ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   subPackages = [ "cmd/naabu/" ];
 
   ldflags = [
@@ -27,6 +30,10 @@ buildGoModule rec {
     "-s"
   ];
 
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "-version" ];
+
   meta = with lib; {
     description = "Fast SYN/CONNECT port scanner";
     longDescription = ''
