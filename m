From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: 0.135.0 -> 0.136.4
Date: Wed, 23 Oct 2024 18:17:35 +0000
Message-ID: <350752.patch.2b6b77ecabda@nixpkgs.nixlore.dev>
In-Reply-To: <350752@nixpkgs.nixlore.dev>
References: <350752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350752/commits/2b6b77ecabda582b9bfe091ede5f03d4edbc3a71
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hugo/package.nix | 58 ++++++++++++++++++++------------
 1 file changed, 37 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index ffc22665098e..7a8f3f8bd214 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -1,25 +1,27 @@
-{ stdenv
-, lib
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, buildPackages
-, testers
-, hugo
+{
+  stdenv,
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  buildPackages,
+  testers,
+  nix-update-script,
+  hugo,
 }:
 
 buildGoModule rec {
   pname = "hugo";
-  version = "0.135.0";
+  version = "0.136.4";
 
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "hugo";
     rev = "refs/tags/v${version}";
-    hash = "sha256-WCWaEVD2HON6feOev9HBfpqBWYIFmfevu6LH0OMtv2Q=";
+    hash = "sha256-wCv0lZqvJNOwL/naFuGb6k0Xyk58NpgH1mkhoNnkSno=";
   };
 
-  vendorHash = "sha256-XIFgmT0VyhRrUNfwy85Ac7YIO9fij0KqVmqb/s3IDVg=";
+  vendorHash = "sha256-KqDsa7MlSONyn7AYOepQ95q1CEM83AhWk23iYSQ4twU=";
 
   doCheck = false;
 
@@ -31,16 +33,24 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  ldflags = [ "-s" "-w" "-X github.com/gohugoio/hugo/common/hugo.vendorInfo=nixpkgs" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/gohugoio/hugo/common/hugo.vendorInfo=nixpkgs"
+  ];
 
-  postInstall = let emulator = stdenv.hostPlatform.emulator buildPackages; in ''
-    ${emulator} $out/bin/hugo gen man
-    installManPage man/*
-    installShellCompletion --cmd hugo \
-      --bash <(${emulator} $out/bin/hugo completion bash) \
-      --fish <(${emulator} $out/bin/hugo completion fish) \
-      --zsh  <(${emulator} $out/bin/hugo completion zsh)
-  '';
+  postInstall =
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      ${emulator} $out/bin/hugo gen man
+      installManPage man/*
+      installShellCompletion --cmd hugo \
+        --bash <(${emulator} $out/bin/hugo completion bash) \
+        --fish <(${emulator} $out/bin/hugo completion fish) \
+        --zsh  <(${emulator} $out/bin/hugo completion zsh)
+    '';
 
   passthru.tests.version = testers.testVersion {
     package = hugo;
@@ -48,12 +58,18 @@ buildGoModule rec {
     version = "v${version}";
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/gohugoio/hugo/releases/tag/v${version}";
     description = "Fast and modern static website engine";
     homepage = "https://gohugo.io";
     license = lib.licenses.asl20;
     mainProgram = "hugo";
-    maintainers = with lib.maintainers; [ schneefux Br1ght0ne Frostman ];
+    maintainers = with lib.maintainers; [
+      schneefux
+      Br1ght0ne
+      Frostman
+    ];
   };
 }
