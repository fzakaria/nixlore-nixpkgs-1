From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytrainer: unpin python 3.10
Date: Sun, 03 Nov 2024 05:56:03 +0000
Message-ID: <353287.patch.52a85ed3d01d@nixpkgs.nixlore.dev>
In-Reply-To: <353287@nixpkgs.nixlore.dev>
References: <353287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353287/commits/52a85ed3d01d9cd274d86d278b9ae006d5d4d756
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `websockets` library, which is a transitive dependency does not
build with Python 3.10 any more. Switching to the default Python
version fixes the build.
---
 pkgs/applications/misc/pytrainer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/pytrainer/default.nix b/pkgs/applications/misc/pytrainer/default.nix
index 5f226752ccd3..80ebfc7c5a11 100644
--- a/pkgs/applications/misc/pytrainer/default.nix
+++ b/pkgs/applications/misc/pytrainer/default.nix
@@ -1,5 +1,5 @@
 { lib
-, python310
+, python3
 , fetchFromGitHub
 , gdk-pixbuf
 , adwaita-icon-theme
@@ -17,7 +17,7 @@
 }:
 
 let
-  python = python310.override {
+  python = python3.override {
     self = python;
     packageOverrides = (self: super: {
       matplotlib = super.matplotlib.override {
