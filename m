From: "xenia" <xenia@awoo.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra{,-bin}: desktop file fixes
Date: Tue, 02 Jul 2024 03:33:58 +0000
Message-ID: <323943.patch.a8476824ee08@nixpkgs.nixlore.dev>
In-Reply-To: <323943@nixpkgs.nixlore.dev>
References: <323943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323943/commits/a8476824ee0861a0fab1cc83f16f536dfab63981
X-GitHub-Login: xeniarose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add StartupWMClass to allow window manager to associate ghidra windows
  with the desktop file
- add `terminal = false` from ghidra into ghidra-bin
---
 pkgs/tools/security/ghidra/build.nix   | 1 +
 pkgs/tools/security/ghidra/default.nix | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index 2a3bb65f8a79..3c739602514c 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -164,6 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
       genericName = "Ghidra Software Reverse Engineering Suite";
       categories = [ "Development" ];
       terminal = false;
+      startupWMClass = "ghidra-Ghidra";
     })
   ];
 
diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index 2788fe15974e..fc9b4d2853dc 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -20,6 +20,8 @@ let
     desktopName = "Ghidra";
     genericName = "Ghidra Software Reverse Engineering Suite";
     categories = [ "Development" ];
+    terminal = false;
+    startupWMClass = "ghidra-Ghidra";
   };
 
 in stdenv.mkDerivation rec {
