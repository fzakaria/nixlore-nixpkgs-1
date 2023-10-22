From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/34] flutter: Remove JIT explanation
Date: Sun, 22 Oct 2023 18:48:42 +0000
Message-ID: <262789.patch.c3237a8d3828@nixpkgs.nixlore.dev>
In-Reply-To: <262789@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789/commits/c3237a8d3828648267c8450b1f7d8ed6af531b30
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it was a patch that was causing the strange behaviour.
---
 pkgs/development/compilers/flutter/flutter-tools.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/compilers/flutter/flutter-tools.nix b/pkgs/development/compilers/flutter/flutter-tools.nix
index 23864cd0f245..bf673400b765 100644
--- a/pkgs/development/compilers/flutter/flutter-tools.nix
+++ b/pkgs/development/compilers/flutter/flutter-tools.nix
@@ -13,11 +13,6 @@
 buildDartApplication.override { inherit dart; } rec {
   pname = "flutter-tools";
   inherit version;
-
-  # The SDK normally uses a JIT snapshot, so we do as well.
-  # Previously, we used a kernel snapshot - but this was found to cause
-  # extremely strange behaviour at runtime (observed in `flutter precache`),
-  # where certain functions would not execute properly.
   dartOutputType = "jit-snapshot";
 
   src = flutterSrc;
