From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenmonitor: 2.0.0 -> unstable-2024-05-21 and new src
Date: Sun, 01 Sep 2024 20:50:53 +0000
Message-ID: <338890.patch.a127e601a576@nixpkgs.nixlore.dev>
In-Reply-To: <338890@nixpkgs.nixlore.dev>
References: <338890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338890/commits/a127e601a5766338506053630285fa357f484861
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old src disappeared, diffed old src and new src and it's okay

(cherry picked from commit 717f39170506b6d790ddef1fc001b0f72be73707)
---
 pkgs/os-specific/linux/zenmonitor/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/zenmonitor/default.nix b/pkgs/os-specific/linux/zenmonitor/default.nix
index 8101f47c6a24..bf9ddbc5fec5 100644
--- a/pkgs/os-specific/linux/zenmonitor/default.nix
+++ b/pkgs/os-specific/linux/zenmonitor/default.nix
@@ -1,14 +1,15 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, gtk3, wrapGAppsHook3 }:
+{ lib, stdenv, fetchFromGitea, pkg-config, gtk3, wrapGAppsHook3 }:
 
 stdenv.mkDerivation rec {
   pname = "zenmonitor";
-  version = "2.0.0";
+  version = "unstable-2024-05-21";
 
-  src = fetchFromGitHub {
-    owner = "Ta180m";
+  src = fetchFromGitea {
+    domain = "git.exozy.me";
+    owner = "a";
     repo = "zenmonitor3";
-    rev = "v${version}";
-    sha256 = "sha256-2EsuSMXnnMg0e0JD1TXJplsi7sOg9em0qqge2WlC6ro=";
+    rev = "a09f0b25d33967fd32f3831304be049b008cdabf";
+    sha256 = "sha256-5N1Hhv2s0cv4Rujw4wFGHyIy7NyKAFThVvAo+xXqSyk=";
   };
 
   buildInputs = [ gtk3 ];
