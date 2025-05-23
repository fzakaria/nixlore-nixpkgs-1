From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] box64: make hello-x86_64 use crossStdenv
Date: Fri, 23 May 2025 06:53:06 +0000
Message-ID: <410056.patch.bb0d35da6e79@nixpkgs.nixlore.dev>
In-Reply-To: <410056@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056/commits/bb0d35da6e79cc44b0061855bc3bbac874a4dbb6
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c567b9710f96..aa94918b79ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1368,7 +1368,10 @@ with pkgs;
   };
 
   box64 = callPackage ../applications/emulators/box64 {
-    hello-x86_64 = if stdenv.hostPlatform.isx86_64 then hello else pkgsCross.gnu64.hello;
+    hello-x86_64 = hello.override {
+      stdenv =
+        if stdenv.hostPlatform.isx86_64 then stdenv else crossStdenv.configs.x86_64-unknown-linux-gnu;
+    };
   };
 
   box86 =
