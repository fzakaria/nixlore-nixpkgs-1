From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umu-launcher: use steam's FHS profile
Date: Tue, 11 Feb 2025 03:31:19 +0000
Message-ID: <381047.patch.fc33393951c2@nixpkgs.nixlore.dev>
In-Reply-To: <381047@nixpkgs.nixlore.dev>
References: <381047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381047/commits/fc33393951c25f1dd1e9edbf4acd0a2e90bc0168
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some games require additional profile/environment, according to:
https://github.com/NixOS/nixpkgs/issues/297662#issuecomment-2647656699

To keep things simple and maintainable, use Steam's `profile` FHS arg.
---
 pkgs/by-name/um/umu-launcher/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
index aa9bf806b89d..a282d7d3e2ab 100644
--- a/pkgs/by-name/um/umu-launcher/package.nix
+++ b/pkgs/by-name/um/umu-launcher/package.nix
@@ -1,11 +1,20 @@
 {
   buildFHSEnv,
   lib,
+  steam,
   umu-launcher-unwrapped,
   extraPkgs ? pkgs: [ ],
   extraLibraries ? pkgs: [ ],
+  extraProfile ? "", # string to append to shell profile
+  extraEnv ? { }, # Environment variables to include in shell profile
   withMultiArch ? true, # Many Wine games need 32-bit libraries.
 }:
+let
+  # Steam is not a dependency, but we re-use some of its implementation
+  steam' = steam.override {
+    inherit extraEnv extraProfile;
+  };
+in
 buildFHSEnv {
   pname = "umu-launcher";
   inherit (umu-launcher-unwrapped) version meta;
@@ -27,4 +36,10 @@ buildFHSEnv {
     ln -s ${umu-launcher-unwrapped}/lib $out/lib
     ln -s ${umu-launcher-unwrapped}/share $out/share
   '';
+
+  # For umu & proton, we need roughly the same environment as Steam.
+  # For simplicity, we use Steam's `profile` implementation.
+  # See https://github.com/NixOS/nixpkgs/pull/381047
+  # And https://github.com/NixOS/nixpkgs/issues/297662#issuecomment-2647656699
+  inherit (steam'.args) profile;
 }
