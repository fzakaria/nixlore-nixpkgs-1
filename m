From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ix: remove
Date: Fri, 11 Apr 2025 14:18:45 +0000
Message-ID: <397949.patch.16c6423fe8c2@nixpkgs.nixlore.dev>
In-Reply-To: <397949@nixpkgs.nixlore.dev>
References: <397949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397949/commits/16c6423fe8c2c4d2af04308ac03b65fa7a2f820a
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ix/ix/package.nix | 44 ----------------------------------
 pkgs/top-level/aliases.nix     |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/ix/ix/package.nix

diff --git a/pkgs/by-name/ix/ix/package.nix b/pkgs/by-name/ix/ix/package.nix
deleted file mode 100644
index 883f6df2fc38..000000000000
--- a/pkgs/by-name/ix/ix/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  resholve,
-  fetchurl,
-  bash,
-  curl,
-}:
-
-resholve.mkDerivation {
-  pname = "ix";
-  version = "20190815";
-
-  src = fetchurl {
-    url = "http://ix.io/client";
-    hash = "sha256-p/j/Nz7tzLJV7HgUwVsiwN1WxCx4Por+HyRgFTTRgnU=";
-  };
-
-  dontUnpack = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 $src $out/bin/ix
-    substituteInPlace $out/bin/ix \
-      --replace '$echo ' ""
-
-    runHook postInstall
-  '';
-
-  solutions.default = {
-    scripts = [ "bin/ix" ];
-    interpreter = "${lib.getExe bash}";
-    inputs = [ curl ];
-  };
-
-  meta = with lib; {
-    broken = true; # ix.io has been offline since 2023-12-10
-    homepage = "http://ix.io";
-    description = "Command line pastebin";
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = platforms.all;
-    mainProgram = "ix";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3a7c90d69a3b..0c12793c660c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -834,6 +834,7 @@ mapAliases {
   isl_0_17 = throw "isl_0_17 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-11-20
   iso-flags-png-320x420 = lib.warnOnInstantiate "iso-flags-png-320x420 has been renamed to iso-flags-png-320x240" iso-flags-png-320x240; # Added 2024-07-17
   itktcl = tclPackages.itktcl; # Added 2024-10-02
+  ix = throw "ix has been removed from Nixpkgs, as the ix.io pastebin has been offline since Dec. 2023"; # Added 2025-04-11
 
   ### J ###
 
