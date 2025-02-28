From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] tail-tray: 0.2.13 -> 0.2.15
Date: Fri, 28 Feb 2025 01:56:39 +0000
Message-ID: <385695.patch.e9ad9d2bf69f@nixpkgs.nixlore.dev>
In-Reply-To: <385695@nixpkgs.nixlore.dev>
References: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695/commits/e9ad9d2bf69ff8bbaec12953bfaaa55a3f9a7977
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed32030d908463cb5a0e83d3c4d2e55daa074b59)
---
 pkgs/by-name/ta/tail-tray/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
index 42d010639c23..640e75fe7945 100644
--- a/pkgs/by-name/ta/tail-tray/package.nix
+++ b/pkgs/by-name/ta/tail-tray/package.nix
@@ -4,20 +4,19 @@
   davfs2,
   cmake,
   stdenv,
-  fetchpatch,
   pkg-config,
   kdePackages,
 }:
 
 stdenv.mkDerivation rec {
   pname = "tail-tray";
-  version = "0.2.13";
+  version = "0.2.15";
 
   src = fetchFromGitHub {
     owner = "SneWs";
     repo = "tail-tray";
     tag = "v${version}";
-    sha256 = "sha256-BzE32XvDEdlS5D8XjZ4m2OEn+6nS0F7oJYX/a/UKhJ4=";
+    sha256 = "sha256-wZj7YTrYChEWL9rnKdkZt6ZKAxJhIcnQIWS8C8uJ2+I=";
   };
 
   nativeBuildInputs = with kdePackages; [
@@ -32,7 +31,9 @@ stdenv.mkDerivation rec {
     davfs2
   ];
 
-  patches = [ ./desktop.patch ];
+  patches = [
+    ./desktop.patch
+  ];
 
   meta = {
     description = "Tray icon to manage Tailscale";
