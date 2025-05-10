From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.dde-api-proxy: 1.0.16 -> 1.0.20
Date: Sat, 10 May 2025 15:53:35 +0000
Message-ID: <405927.patch.b5b123355934@nixpkgs.nixlore.dev>
In-Reply-To: <405927@nixpkgs.nixlore.dev>
References: <405927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405927/commits/b5b12335593453976d305344003d2fb6e90bfb7b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-23222.
https://security.opensuse.org/2025/01/24/dde-api-proxy-privilege-escalation.html

https://github.com/linuxdeepin/dde-api-proxy/blob/1.0.20/debian/changelog
(cherry picked from commit 4bdffb4a37fbf85c6f3b43a76a1f28c5e685c93f)
---
 pkgs/desktops/deepin/core/dde-api-proxy/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/deepin/core/dde-api-proxy/default.nix b/pkgs/desktops/deepin/core/dde-api-proxy/default.nix
index a46ead0f6e7c..ab2b3a5c5292 100644
--- a/pkgs/desktops/deepin/core/dde-api-proxy/default.nix
+++ b/pkgs/desktops/deepin/core/dde-api-proxy/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "dde-api-proxy";
-  version = "1.0.16";
+  version = "1.0.20";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = "dde-api-proxy";
     rev = version;
-    hash = "sha256-kWodNftOPLIiQNPHAIC9p3VHFAis8FAI7vLJTqahAtU=";
+    hash = "sha256-QE31BOh2LFlY6te+2+nSHGbhLsikSX8V7xSvcLzCWRA=";
   };
 
   postPatch = ''
@@ -33,6 +33,7 @@ stdenv.mkDerivation rec {
     cmake
     pkg-config
     libsForQt5.wrapQtAppsHook
+    libsForQt5.polkit-qt
   ];
 
   buildInputs = [
