From: "Hacky-The-Sheep" <jon.nguyen7@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixed hashes/builds pass
Date: Wed, 13 Mar 2024 04:36:56 +0000
Message-ID: <295515.patch.51677ad91c9f@nixpkgs.nixlore.dev>
In-Reply-To: <295515@nixpkgs.nixlore.dev>
References: <295515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295515/commits/51677ad91c9f3af6e466f547f1c30193a5e028d1
X-GitHub-Login: Hacky-The-Sheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gonamer/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gonamer/default.nix b/pkgs/by-name/go/gonamer/default.nix
index bfb24bf53e73..3cf97eeb5f56 100644
--- a/pkgs/by-name/go/gonamer/default.nix
+++ b/pkgs/by-name/go/gonamer/default.nix
@@ -8,10 +8,10 @@ buildGoModule rec {
     owner = "Hacky-The-Sheep";
     repo = "gonamer";
     rev = "v${version}";
-    hash = lib.fakeHash;
+    hash = "sha256-tETbOQ3+alWATj+cljddPwRV+WN2Y50W+OW+rG3FW6g=";
   };
 
-  vendorHash = lib.fakeHash;
+  vendorHash = null;
 
   GOWORK = "off";
 
@@ -22,8 +22,6 @@ buildGoModule rec {
   ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
 
   postInstall = ''
-    $out/bin/gonamer man > gonamer.1
-    installManPage gonamer.1
     installShellCompletion --cmd gonamer \
       --bash <($out/bin/gonamer completion bash) \
       --fish <($out/bin/gonamer completion fish) \
