From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/25] wireguard-go: mark broken
Date: Fri, 28 Mar 2025 14:36:46 +0000
Message-ID: <394017.patch.eeb90f652a5e@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017/commits/eeb90f652a5e180e9e4a8556b411bf9c5635fb7d
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/tools/networking/wireguard-go/default.nix | 3 +++
 pkgs/top-level/all-packages.nix                | 4 +---
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
index f94e55656bd3..8e4908c20a7f 100644
--- a/pkgs/tools/networking/wireguard-go/default.nix
+++ b/pkgs/tools/networking/wireguard-go/default.nix
@@ -47,5 +47,8 @@ buildGoModule rec {
       zx2c4
     ];
     mainProgram = "wireguard-go";
+    # Doesn't build with Go toolchain >1.22, build error:
+    # 'link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg'.
+    broken = true;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 469c156357fb..b41e0f25bc77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5693,9 +5693,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Foundation IOBluetooth;
   };
 
-  wireguard-go = callPackage ../tools/networking/wireguard-go {
-    buildGoModule = buildGo122Module;
-  };
+  wireguard-go = callPackage ../tools/networking/wireguard-go { };
 
   wring = nodePackages.wring;
 
