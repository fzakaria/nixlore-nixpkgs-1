From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umu-launcher: enable `multiArch`
Date: Tue, 04 Feb 2025 22:02:18 +0000
Message-ID: <379425.patch.4c7f5f658b43@nixpkgs.nixlore.dev>
In-Reply-To: <379425@nixpkgs.nixlore.dev>
References: <379425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379425/commits/4c7f5f658b4378669f420ca886b73e87644523c5
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many Wine games need 32-bit libraries.

Allow overriding via `withMultiArch`.
---
 pkgs/by-name/um/umu-launcher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
index ec120b8a23d2..aa9bf806b89d 100644
--- a/pkgs/by-name/um/umu-launcher/package.nix
+++ b/pkgs/by-name/um/umu-launcher/package.nix
@@ -4,6 +4,7 @@
   umu-launcher-unwrapped,
   extraPkgs ? pkgs: [ ],
   extraLibraries ? pkgs: [ ],
+  withMultiArch ? true, # Many Wine games need 32-bit libraries.
 }:
 buildFHSEnv {
   pname = "umu-launcher";
@@ -17,6 +18,7 @@ buildFHSEnv {
     ]
     ++ extraPkgs pkgs;
   multiPkgs = extraLibraries;
+  multiArch = withMultiArch;
 
   executableName = umu-launcher-unwrapped.meta.mainProgram;
   runScript = lib.getExe umu-launcher-unwrapped;
