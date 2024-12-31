From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papeer: install shell completion files
Date: Tue, 31 Dec 2024 10:10:30 +0000
Message-ID: <369620.patch.37acc4a5d1fd@nixpkgs.nixlore.dev>
In-Reply-To: <369620@nixpkgs.nixlore.dev>
References: <369620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369620/commits/37acc4a5d1fd4c87a5165bc9c1ee1274abbea0d1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papeer/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/papeer/package.nix b/pkgs/by-name/pa/papeer/package.nix
index aba9b64bfab8..d123378f052f 100644
--- a/pkgs/by-name/pa/papeer/package.nix
+++ b/pkgs/by-name/pa/papeer/package.nix
@@ -1,4 +1,9 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
 
 buildGoModule rec {
   pname = "papeer";
@@ -13,6 +18,14 @@ buildGoModule rec {
 
   vendorHash = "sha256-3QRSdkx9p0H+zPB//bpWCBKKjKjrx0lHMk5lFm+U7pA=";
 
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = ''
+    installShellCompletion --cmd papeer \
+      --bash <($out/bin/papeer completion bash) \
+      --fish <($out/bin/papeer completion fish) \
+      --zsh <($out/bin/papeer completion zsh)
+  '';
+
   doCheck = false; # uses network
 
   meta = {
