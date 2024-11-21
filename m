From: "Marcelo Giles" <marcelogiles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add installCheck
Date: Thu, 21 Nov 2024 00:05:48 +0000
Message-ID: <357718.patch.d5a20c03aa47@nixpkgs.nixlore.dev>
In-Reply-To: <357718@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718/commits/d5a20c03aa4721e8b47a5817566d1861f80826eb
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudquery/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
index d1ff8af97edf..92dc2065d7fe 100644
--- a/pkgs/by-name/cl/cloudquery/package.nix
+++ b/pkgs/by-name/cl/cloudquery/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   installShellFiles,
   stdenvNoCC,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -27,9 +28,6 @@ buildGoModule rec {
     installShellFiles
   ];
 
-  # Some checks fail to download deps
-  doCheck = false;
-
   ldflags = [
     "-s"
     "-w"
@@ -48,6 +46,12 @@ buildGoModule rec {
         --zsh <($out/bin/cloudquery completion zsh)
     '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
   meta = {
     description = "Data movement tool to sync data from any source to any destination";
     mainProgram = "cloudquery";
