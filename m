From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-your-shell: Add generate-config script
Date: Thu, 29 May 2025 20:20:28 +0000
Message-ID: <412167.patch.feef46cb80cc@nixpkgs.nixlore.dev>
In-Reply-To: <412167@nixpkgs.nixlore.dev>
References: <412167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412167/commits/feef46cb80cc0fd17371a7c90042db0401a4b72f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This lets users generate a shell configuration file from Nix, for use
with `home-manager` and similar:

    { config, pkgs, ... }: {
      home.file."${config.xdg.configHome}/nushell/nix-your-shell.nu".source =
        pkgs.nix-your-shell.generate-config "nu";
    }

See: https://github.com/MercuryTechnologies/nix-your-shell/issues/81
---
 pkgs/by-name/ni/nix-your-shell/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-your-shell/package.nix b/pkgs/by-name/ni/nix-your-shell/package.nix
index bda305c30d35..a662a3b0b563 100644
--- a/pkgs/by-name/ni/nix-your-shell/package.nix
+++ b/pkgs/by-name/ni/nix-your-shell/package.nix
@@ -3,6 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
+  runCommand,
+  nix-your-shell,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "nix-your-shell";
@@ -11,13 +13,22 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "MercuryTechnologies";
     repo = "nix-your-shell";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-FjGjLq/4qeZz9foA7pfz1hiXvsdmbnzB3BpiTESLE1c=";
   };
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-zQpK13iudyWDZbpAN8zm9kKmz8qy3yt8JxT4lwq4YF0=";
 
+  passthru = {
+    generate-config =
+      shell:
+      runCommand "nix-your-shell-config" { } ''
+        ${lib.getExe nix-your-shell} ${lib.escapeShellArg shell} >> "$out"
+      '';
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     mainProgram = "nix-your-shell";
     description = "`nix` and `nix-shell` wrapper for shells other than `bash`";
@@ -26,6 +37,4 @@ rustPlatform.buildRustPackage rec {
     license = [ lib.licenses.mit ];
     maintainers = with lib.maintainers; [ _9999years ];
   };
-
-  passthru.updateScript = nix-update-script { };
 }
