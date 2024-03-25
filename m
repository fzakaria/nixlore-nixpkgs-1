From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] devenv: add version test
Date: Mon, 25 Mar 2024 19:57:25 +0000
Message-ID: <298998.patch.c40032835e6e@nixpkgs.nixlore.dev>
In-Reply-To: <298998@nixpkgs.nixlore.dev>
References: <298998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298998/commits/c40032835e6ef5892c7c5af99a03d58f9d5be3ca
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devenv/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 10d061f591f8..2d482956eed4 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , makeWrapper
 , rustPlatform
+, testers
 
 , cachix
 , darwin
@@ -10,6 +11,8 @@
 , nix
 , openssl
 , pkg-config
+
+, devenv  # required to run version test
 }:
 
 let
@@ -50,6 +53,13 @@ in rustPlatform.buildRustPackage {
     wrapProgram $out/bin/devenv --set DEVENV_NIX ${devenv_nix} --prefix PATH ":" "$out/bin:${cachix}/bin"
   '';
 
+  passthru.tests = {
+    version = testers.testVersion {
+      package = devenv;
+      command = "export XDG_DATA_HOME=$PWD; devenv version";
+    };
+  };
+
   meta = {
     changelog = "https://github.com/cachix/devenv/releases/tag/v${version}";
     description = "Fast, Declarative, Reproducible, and Composable Developer Environments";
