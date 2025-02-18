From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-your-shell: Add generate-config script
Date: Tue, 18 Feb 2025 18:30:27 +0000
Message-ID: <383164.patch.7f2af7e2a61f@nixpkgs.nixlore.dev>
In-Reply-To: <383164@nixpkgs.nixlore.dev>
References: <383164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383164/commits/7f2af7e2a61f31f605863beab3b5c930caa0c901
X-GitHub-Login: 9999years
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
 pkgs/by-name/ni/nix-your-shell/package.nix | 55 ++++++++++++++--------
 1 file changed, 35 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ni/nix-your-shell/package.nix b/pkgs/by-name/ni/nix-your-shell/package.nix
index bda305c30d35..adc147a7eaa8 100644
--- a/pkgs/by-name/ni/nix-your-shell/package.nix
+++ b/pkgs/by-name/ni/nix-your-shell/package.nix
@@ -2,30 +2,45 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  runCommand,
   nix-update-script,
 }:
-rustPlatform.buildRustPackage rec {
-  pname = "nix-your-shell";
+let
+  generate-config =
+    shell:
+    runCommand "nix-your-shell-config" { } ''
+      ${lib.getExe pkg} ${lib.escapeShellArg shell} >> "$out"
+    '';
+
   version = "1.4.6";
 
-  src = fetchFromGitHub {
-    owner = "MercuryTechnologies";
-    repo = "nix-your-shell";
-    rev = "v${version}";
-    hash = "sha256-FjGjLq/4qeZz9foA7pfz1hiXvsdmbnzB3BpiTESLE1c=";
-  };
+  pkg = rustPlatform.buildRustPackage {
+    pname = "nix-your-shell";
+    version = "1.4.6";
 
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-zQpK13iudyWDZbpAN8zm9kKmz8qy3yt8JxT4lwq4YF0=";
+    src = fetchFromGitHub {
+      owner = "MercuryTechnologies";
+      repo = "nix-your-shell";
+      tag = "v${version}";
+      hash = "sha256-FjGjLq/4qeZz9foA7pfz1hiXvsdmbnzB3BpiTESLE1c=";
+    };
 
-  meta = {
-    mainProgram = "nix-your-shell";
-    description = "`nix` and `nix-shell` wrapper for shells other than `bash`";
-    homepage = "https://github.com/MercuryTechnologies/nix-your-shell";
-    changelog = "https://github.com/MercuryTechnologies/nix-your-shell/releases/tags/v${version}";
-    license = [ lib.licenses.mit ];
-    maintainers = with lib.maintainers; [ _9999years ];
-  };
+    useFetchCargoVendor = true;
+    cargoHash = "sha256-zQpK13iudyWDZbpAN8zm9kKmz8qy3yt8JxT4lwq4YF0=";
 
-  passthru.updateScript = nix-update-script { };
-}
+    passthru = {
+      inherit generate-config;
+      updateScript = nix-update-script { };
+    };
+
+    meta = {
+      mainProgram = "nix-your-shell";
+      description = "`nix` and `nix-shell` wrapper for shells other than `bash`";
+      homepage = "https://github.com/MercuryTechnologies/nix-your-shell";
+      changelog = "https://github.com/MercuryTechnologies/nix-your-shell/releases/tags/v${version}";
+      license = [ lib.licenses.mit ];
+      maintainers = with lib.maintainers; [ _9999years ];
+    };
+  };
+in
+pkg
