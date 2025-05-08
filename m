From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tail-tray: 0.2.21 -> 0.2.22
Date: Thu, 08 May 2025 06:49:00 +0000
Message-ID: <405140.patch.9677ba266616@nixpkgs.nixlore.dev>
In-Reply-To: <405140@nixpkgs.nixlore.dev>
References: <405140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405140/commits/9677ba26661675278befbcc5a002f342b204a643
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tail-tray/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
index 8acc87c9446e..e91844da2856 100644
--- a/pkgs/by-name/ta/tail-tray/package.nix
+++ b/pkgs/by-name/ta/tail-tray/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   davfs2,
   cmake,
+  extra-cmake-modules,
   stdenv,
   pkg-config,
   kdePackages,
@@ -10,25 +11,32 @@
 
 stdenv.mkDerivation rec {
   pname = "tail-tray";
-  version = "0.2.21";
+  version = "0.2.22";
 
   src = fetchFromGitHub {
     owner = "SneWs";
     repo = "tail-tray";
     tag = "v${version}";
-    sha256 = "sha256-zdmU4GdEVOT8wUgOxJAGsLQEb35O/RUjc8HcYpwIkiM=";
+    sha256 = "sha256-1tYuZBJFIGwub3wJR/Ms1Dybhn3KMzKYrpgzZEXwqWU=";
   };
 
   nativeBuildInputs = with kdePackages; [
     wrapQtAppsHook
     qttools
     cmake
+    extra-cmake-modules
     pkg-config
   ];
 
   buildInputs = with kdePackages; [
     qtbase
     davfs2
+    knotifyconfig
+  ];
+
+  cmakeFlags = [
+    "-DKNOTIFICATIONS_ENABLED=ON"
+    "-DDAVFS_ENABLED=ON"
   ];
 
   patches = [
