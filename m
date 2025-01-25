From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoadb: remove
Date: Sat, 25 Jan 2025 10:24:01 +0000
Message-ID: <376640.patch.de7f8d643463@nixpkgs.nixlore.dev>
In-Reply-To: <376640@nixpkgs.nixlore.dev>
References: <376640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376640/commits/de7f8d6434639c6db48cab7c32a12a70e110cedb
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5 years since the last upstream commit.  Lockfile is too old for
fetchCargoVendor.
---
 pkgs/by-name/au/autoadb/package.nix | 27 ---------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/au/autoadb/package.nix

diff --git a/pkgs/by-name/au/autoadb/package.nix b/pkgs/by-name/au/autoadb/package.nix
deleted file mode 100644
index a0bb4f32a565..000000000000
--- a/pkgs/by-name/au/autoadb/package.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "autoadb";
-  version = "unstable-2020-06-01";
-
-  src = fetchFromGitHub {
-    owner = "rom1v";
-    repo = pname;
-    rev = "7f8402983603a9854bf618a384f679a17cd85e2d";
-    sha256 = "sha256-9Sv38dCtvbqvxSnRpq+HsIwF/rfLUVZbi0J+mltLres=";
-  };
-
-  cargoHash = "sha256-xxmBgJqtWq1FLWTaC8SjaBoSXkPcIZYrSOc+hCEN778=";
-
-  meta = with lib; {
-    description = "Execute a command whenever a device is adb-connected";
-    homepage = "https://github.com/rom1v/autoadb";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ shawn8901 ];
-    mainProgram = "autoadb";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af905e1b5a9c..6141bce3c875 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -130,6 +130,7 @@ mapAliases {
   auditBlasHook = throw "'auditBlasHook' has been removed since it never worked"; # Added 2024-04-02
   aumix = throw "'aumix' has been removed due to lack of maintenance upstream. Consider using 'pamixer' for CLI or 'pavucontrol' for GUI"; # Added 2024-09-14
   authy = throw "'authy' has been removed since it reached end of life"; # Added 2024-04-19
+  autoadb = throw "'autoadb' has been removed due to lack of maintenance upstream"; # Added 2025-01-25
   avldrums-lv2 = throw "'avldrums-lv2' has been renamed to/replaced by 'x42-avldrums'"; # Converted to throw 2024-10-17
   avrlibcCross = avrlibc; # Added 2024-09-06
   awesome-4-0 = awesome; # Added 2022-05-05
