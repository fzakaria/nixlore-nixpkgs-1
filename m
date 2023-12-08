From: "David Arnold" <dgx.arnold@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adrgen: add shell completion
Date: Fri, 08 Dec 2023 10:11:59 +0000
Message-ID: <272863.patch.e419907f36ef@nixpkgs.nixlore.dev>
In-Reply-To: <272863@nixpkgs.nixlore.dev>
References: <272863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272863/commits/e419907f36ef908ccc653cc3ceaa2ee23b61eb6c
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/adrgen/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/misc/adrgen/default.nix b/pkgs/tools/misc/adrgen/default.nix
index 4560d5f8929c..58cd0934106c 100644
--- a/pkgs/tools/misc/adrgen/default.nix
+++ b/pkgs/tools/misc/adrgen/default.nix
@@ -4,6 +4,7 @@
 , fetchpatch
 , testers
 , adrgen
+, installShellFiles
 }:
 
 buildGoModule rec {
@@ -17,6 +18,9 @@ buildGoModule rec {
     hash = "sha256-9EiJe5shhwbjLIvUQMUTSGTgCA+r3RdkLkPRPoWvZ3g=";
   };
 
+  nativeBuildInputs = [ installShellFiles ];
+
+
   vendorHash = "sha256-RXwwv3Q/kQ6FondpiUm5XZogAVK2aaVmKu4hfr+AnAM=";
 
   ldflags = [ "-s" "-w" ];
@@ -27,6 +31,13 @@ buildGoModule rec {
     version = "v${version}";
   };
 
+  postInstall = ''
+    installShellCompletion --cmd adrgen \
+      --bash <($out/bin/adrgen completion bash) \
+      --fish <($out/bin/adrgen completion fish) \
+      --zsh <($out/bin/adrgen completion zsh)
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/asiermarques/adrgen";
     description = "A command-line tool for generating and managing Architecture Decision Records";
