From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] koboldcpp: use python3 instead of python311
Date: Sat, 20 Jul 2024 22:45:21 +0000
Message-ID: <328763.patch.88d314300458@nixpkgs.nixlore.dev>
In-Reply-To: <328763@nixpkgs.nixlore.dev>
References: <328763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328763/commits/88d31430045811231a38bb3677d48a3c296d9031
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reason: https://github.com/NixOS/nixpkgs/pull/314450#discussion_r1617133115
(cherry picked from commit c5da1f1164962d2d91d33f70de71990220db16d3)
---
 pkgs/by-name/ko/koboldcpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 4b22ca58e5ae..510277c549e6 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -4,7 +4,7 @@
   stdenv,
   makeWrapper,
   gitUpdater,
-  python311Packages,
+  python3Packages,
   tk,
 
   darwin,
@@ -56,10 +56,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     makeWrapper
-    python311Packages.wrapPython
+    python3Packages.wrapPython
   ];
 
-  pythonInputs = builtins.attrValues { inherit (python311Packages) tkinter customtkinter packaging; };
+  pythonInputs = builtins.attrValues { inherit (python3Packages) tkinter customtkinter packaging; };
 
   buildInputs =
     [ tk ]
