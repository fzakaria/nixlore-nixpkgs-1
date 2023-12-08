From: "David Arnold" <dgx.arnold@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adrgen: 0.4.0-beta -> 0.4.1-beta
Date: Fri, 08 Dec 2023 10:11:58 +0000
Message-ID: <272863.patch.be4d54e0f5b8@nixpkgs.nixlore.dev>
In-Reply-To: <272863@nixpkgs.nixlore.dev>
References: <272863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272863/commits/be4d54e0f5b879f879ec985cc729ef76834165ec
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/adrgen/default.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/misc/adrgen/default.nix b/pkgs/tools/misc/adrgen/default.nix
index 6f8c50bd19d0..4560d5f8929c 100644
--- a/pkgs/tools/misc/adrgen/default.nix
+++ b/pkgs/tools/misc/adrgen/default.nix
@@ -8,26 +8,19 @@
 
 buildGoModule rec {
   pname = "adrgen";
-  version = "0.4.0-beta";
+  version = "0.4.1-beta";
 
   src = fetchFromGitHub {
     owner = "asiermarques";
     repo = "adrgen";
     rev = "v${version}";
-    hash = "sha256-2ZE/orsfwL59Io09c4yfXt2enVmpSM/QHlUMgyd9RYQ=";
+    hash = "sha256-9EiJe5shhwbjLIvUQMUTSGTgCA+r3RdkLkPRPoWvZ3g=";
   };
 
-  patches = [
-    # https://github.com/asiermarques/adrgen/pull/14
-    (fetchpatch {
-      name = "update-x-sys-for-go-1.18-on-aarch64-darwin.patch";
-      url = "https://github.com/asiermarques/adrgen/commit/485dc383106467d1029ee6d92c9bcbc3c2281626.patch";
-      hash = "sha256-38ktHrRgW5ysQmafvFthNtkZ6nnM61z4yEA7wUGmWb4=";
-    })
-  ];
-
   vendorHash = "sha256-RXwwv3Q/kQ6FondpiUm5XZogAVK2aaVmKu4hfr+AnAM=";
 
+  ldflags = [ "-s" "-w" ];
+
   passthru.tests.version = testers.testVersion {
     package = adrgen;
     command = "adrgen version";
