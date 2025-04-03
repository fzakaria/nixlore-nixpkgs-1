From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio: fix eval
Date: Thu, 03 Apr 2025 03:42:45 +0000
Message-ID: <395654.patch.fd715561cbe8@nixpkgs.nixlore.dev>
In-Reply-To: <395654@nixpkgs.nixlore.dev>
References: <395654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395654/commits/fd715561cbe88c28a583a41554d298323b38e59c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to fail with

    error: do not use python3Packages when building Python packages, specify each used package as a separate argument
---
 pkgs/development/embedded/platformio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/embedded/platformio/default.nix b/pkgs/development/embedded/platformio/default.nix
index 8843c36a9f6a..53eb74caaf79 100644
--- a/pkgs/development/embedded/platformio/default.nix
+++ b/pkgs/development/embedded/platformio/default.nix
@@ -1,10 +1,10 @@
-{ newScope, python3Packages }:
+{ newScope }:
 
 let
   callPackage = newScope self;
 
   self = {
-    platformio-core = python3Packages.callPackage ./core.nix { };
+    platformio-core = callPackage ./core.nix { };
 
     platformio-chrootenv = callPackage ./chrootenv.nix { };
   };
