From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] installShellFiles: set passthru directly instead of overriding it
Date: Wed, 04 Sep 2024 20:58:05 +0000
Message-ID: <339622.patch.56ff39832db9@nixpkgs.nixlore.dev>
In-Reply-To: <339622@nixpkgs.nixlore.dev>
References: <339622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339622/commits/56ff39832db97b06ab3abc658a4569a30c6449f6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/installShellFiles/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/in/installShellFiles/package.nix b/pkgs/by-name/in/installShellFiles/package.nix
index 87787ad872ee..f1cf436a9b79 100644
--- a/pkgs/by-name/in/installShellFiles/package.nix
+++ b/pkgs/by-name/in/installShellFiles/package.nix
@@ -5,14 +5,12 @@
 }:
 
 # See the header comment in ./setup-hook.sh for example usage.
-let
-  setupHook = makeSetupHook { name = "install-shell-files"; } ./setup-hook.sh;
-in
-setupHook.overrideAttrs (oldAttrs: {
-  passthru = (oldAttrs.passthru or { }) // {
+makeSetupHook {
+  name = "install-shell-files";
+  passthru = {
     tests = lib.packagesFromDirectoryRecursive {
       inherit callPackage;
       directory = ./tests;
     };
   };
-})
+} ./setup-hook.sh
