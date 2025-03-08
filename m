From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balanceofsatoshis: 15.8.15 -> 19.4.10
Date: Sat, 08 Mar 2025 13:27:01 +0000
Message-ID: <388209.patch.bb3649c5d5c9@nixpkgs.nixlore.dev>
In-Reply-To: <388209@nixpkgs.nixlore.dev>
References: <388209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388209/commits/bb3649c5d5c9c668622bbd95fab6dcb3c5d7a3e3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balanceofsatoshis/package.nix | 21 +++++--------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ba/balanceofsatoshis/package.nix b/pkgs/by-name/ba/balanceofsatoshis/package.nix
index 54d611eaec92..061c03fa8ade 100644
--- a/pkgs/by-name/ba/balanceofsatoshis/package.nix
+++ b/pkgs/by-name/ba/balanceofsatoshis/package.nix
@@ -2,39 +2,28 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  installShellFiles,
   python3,
 }:
 
 buildNpmPackage rec {
   pname = "balanceofsatoshis";
-  version = "15.8.15";
+  version = "19.4.10";
 
   src = fetchFromGitHub {
     owner = "alexbosworth";
     repo = "balanceofsatoshis";
-    rev = "v${version}";
-    hash = "sha256-8GWITeFn7ELUH7bxcNlmQvgperQutBwVUhp2yjeEWrM=";
+    tag = "v${version}";
+    hash = "sha256-WJuxe3k8ZLlkB5SpvE1DSyxQsc5bYEKVsM8tt5vdYOU=";
   };
 
-  npmDepsHash = "sha256-lTXv4pEjrzcOK68RO1K007r7dCbAyc45G8Oy8V3XLts=";
+  npmDepsHash = "sha256-dsWYUCPbiF/L3RcdcaWVn6TnU1/XMy9l7eQgHrBYW4o=";
 
-  nativeBuildInputs = [
-    installShellFiles
-    python3
-  ];
+  nativeBuildInputs = [ python3 ];
 
   dontNpmBuild = true;
 
   npmFlags = [ "--ignore-scripts" ];
 
-  postInstall = ''
-    installShellCompletion --cmd bos \
-        --bash <($out/bin/bos completion bash) \
-        --zsh <($out/bin/bos completion zsh) \
-        --fish <($out/bin/bos completion fish)
-  '';
-
   meta = {
     changelog = "https://github.com/alexbosworth/balanceofsatoshis/blob/${src.rev}/CHANGELOG.md";
     description = "Tool for working with the balance of your satoshis on LND";
