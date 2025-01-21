From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umu-launcher: fix overriding umu-launcher-unwrapped arg
Date: Tue, 21 Jan 2025 16:49:03 +0000
Message-ID: <375588.patch.b14e7f21b99a@nixpkgs.nixlore.dev>
In-Reply-To: <375588@nixpkgs.nixlore.dev>
References: <375588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375588/commits/b14e7f21b99a23007d19919fb238d35b46a3aa34
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the unwrapped package to be properly overridden.
---
 pkgs/by-name/um/umu-launcher/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
index 46de6e41b61b..b51066e18a8a 100644
--- a/pkgs/by-name/um/umu-launcher/package.nix
+++ b/pkgs/by-name/um/umu-launcher/package.nix
@@ -7,7 +7,8 @@ buildFHSEnv {
   pname = "umu-launcher";
   inherit (umu-launcher-unwrapped) version meta;
 
-  targetPkgs = pkgs: [ pkgs.umu-launcher-unwrapped ];
+  # Use umu-launcher-unwrapped from the package args, to simplify overriding
+  targetPkgs = _: [ umu-launcher-unwrapped ];
 
   executableName = umu-launcher-unwrapped.meta.mainProgram;
   runScript = lib.getExe umu-launcher-unwrapped;
