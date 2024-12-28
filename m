From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] threema-desktop: fix build
Date: Sat, 28 Dec 2024 13:18:34 +0000
Message-ID: <368813.patch.6e2b069f95de@nixpkgs.nixlore.dev>
In-Reply-To: <368813@nixpkgs.nixlore.dev>
References: <368813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368813/commits/6e2b069f95de7292886d6000db72c9c04ef086b9
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The threema-web build fails with nodejs_22, setting it back to
20 fixes the build.
---
 pkgs/by-name/th/threema-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/th/threema-desktop/package.nix b/pkgs/by-name/th/threema-desktop/package.nix
index 8125a18a2ae7..a33f60a790c5 100644
--- a/pkgs/by-name/th/threema-desktop/package.nix
+++ b/pkgs/by-name/th/threema-desktop/package.nix
@@ -6,6 +6,7 @@
   copyDesktopItems,
   makeWrapper,
   electron,
+  nodejs_20,
   python3,
 }:
 
@@ -36,6 +37,8 @@ let
       (python3.withPackages (ps: [ ps.setuptools ])) # Used by gyp
     ];
 
+    nodejs = nodejs_20;
+
     patches = [
       "${electronSrc}/tools/patches/patch-user-agent.patch"
       "${electronSrc}/tools/patches/patch-looks.patch"
