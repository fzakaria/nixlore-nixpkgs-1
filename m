From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] u-config: enable version check
Date: Sun, 06 Apr 2025 18:23:09 +0000
Message-ID: <396618.patch.995ec005e93d@nixpkgs.nixlore.dev>
In-Reply-To: <396618@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618/commits/995ec005e93d0c46d16468fd2b26f7a751c5c898
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on 357dfac06f98eaa4a7e6e6bcc11e53ae3dee27b6 by @marcin-serwin.
---
 pkgs/by-name/u-/u-config/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
index 20655172a87f..cc88e1807689 100644
--- a/pkgs/by-name/u-/u-config/package.nix
+++ b/pkgs/by-name/u-/u-config/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -34,9 +35,12 @@ stdenv.mkDerivation (
     };
 
     nativeBuildInputs = [ installShellFiles ];
+    nativeInstallCheckInputs = [ versionCheckHook ];
 
     dontConfigure = true;
     doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+    doInstallCheck = true;
+    versionCheckProgram = "${placeholder "out"}/bin/${binary}";
 
     # build without using Makefile as recommended by upstream
     buildPhase = ''
