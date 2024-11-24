From: "Andreas Zweili" <andreas@zweili.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torq: drop
Date: Sun, 24 Nov 2024 11:42:49 +0000
Message-ID: <358683.patch.ce7cc9146eee@nixpkgs.nixlore.dev>
In-Reply-To: <358683@nixpkgs.nixlore.dev>
References: <358683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358683/commits/ce7cc9146eeee38df2b0160828b29b11c803bd45
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |  2 +
 pkgs/by-name/to/torq/package.nix              | 61 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 3 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/to/torq/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index e62065775b91..0256817ec7ea 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -760,6 +760,8 @@
   rather than dotnet 6. For packages that still need dotnet 6, use
   `dotnet-sdk_6`, etc.
 
+- torq has been removed because upstreamed went closed source.
+
 ## Other Notable Changes {#sec-release-24.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/to/torq/package.nix b/pkgs/by-name/to/torq/package.nix
deleted file mode 100644
index 7518508f64b1..000000000000
--- a/pkgs/by-name/to/torq/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib
-, buildGoModule
-, buildNpmPackage
-, fetchFromGitHub
-}:
-
-let
-  pname = "torq";
-  version = "0.18.19";
-
-  src = fetchFromGitHub {
-    owner = "lncapital";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-qJIAH8SrB5a7j6ptorEm6fryZj63vDQIUQIgRsVn1us=";
-  };
-
-  web = buildNpmPackage {
-    pname = "${pname}-frontend";
-    inherit version;
-    src = "${src}/web";
-    npmDepsHash = "sha256-WulYJE2pdVa5hquV/7UjR1z9PkglJXOq5fv8nLa4wos=";
-
-    # copied from upstream Dockerfile
-    npmInstallFlags = [ "--legacy-peer-deps" ];
-    TSX_COMPILE_ON_ERROR="true";
-    ESLINT_NO_DEV_ERRORS="true";
-
-    # override npmInstallHook, we only care about the build/ directory
-    installPhase = ''
-      mkdir $out
-      cp -r build/* $out/
-    '';
-  };
-in
-buildGoModule rec {
-  inherit pname version src;
-
-  vendorHash = "sha256-bvisI589Gq9IdyJEqI+uzs3iDPOTUkq95P3n/KoFhF0=";
-
-  subPackages = [ "cmd/torq" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/lncapital/torq/build.version=v${version}"
-  ];
-
-  postInstall = ''
-    mkdir -p $out/web/build
-    cp -r ${web}/* $out/web/build/
-  '';
-
-  meta = with lib; {
-    description = "Capital management tool for lightning network nodes";
-    license = licenses.mit;
-    homepage = "https://github.com/lncapital/torq";
-    maintainers = with maintainers; [ mmilata prusnak ];
-    mainProgram = "torq";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bfa9d66f486f..1dbbdaf725c6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1227,6 +1227,7 @@ mapAliases {
   tokyo-night-gtk = tokyonight-gtk-theme; # Added 2024-01-28
   tomcat_connectors = apacheHttpdPackages.mod_jk; # Added 2024-06-07
   tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
+  torq = throw "torq has been removed because the project went closed source"; # Added 2024-11-24
   transmission = lib.warn (transmission3Warning {}) transmission_3; # Added 2024-06-10
   transmission-gtk = lib.warn (transmission3Warning {suffix = "-gtk";}) transmission_3-gtk; # Added 2024-06-10
   transmission-qt = lib.warn (transmission3Warning {suffix = "-qt";}) transmission_3-qt; # Added 2024-06-10
