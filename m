From: "Gytis Ivaskevicius" <me@gytis.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brave: fix vulkan support
Date: Fri, 31 Jan 2025 03:14:43 +0000
Message-ID: <378184.patch.c6adda57f6e9@nixpkgs.nixlore.dev>
In-Reply-To: <378184@nixpkgs.nixlore.dev>
References: <378184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378184/commits/c6adda57f6e9c1b24d5f72b04fa2ac295470cbd1
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brave/make-brave.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 9b098c5213dc..09facb03a83a 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -49,6 +49,7 @@
   coreutils,
   xorg,
   zlib,
+  vulkan-loader,
 
   # Darwin dependencies
   unzip,
@@ -69,8 +70,7 @@
   libva,
   enableVideoAcceleration ? libvaSupport,
 
-  # For Vulkan support (--enable-features=Vulkan); disabled by default as it seems to break VA-API
-  vulkanSupport ? false,
+  vulkanSupport ? true,
   addDriverRunpath,
   enableVulkan ? vulkanSupport,
 }:
@@ -139,6 +139,7 @@ let
       libkrb5
       qt6.qtbase
     ]
+    ++ optional enableVulkan vulkan-loader
     ++ optional pulseSupport libpulseaudio
     ++ optional libvaSupport libva;
 
