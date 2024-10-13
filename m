From: "jmir1" <joel@miramon.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Modify the `path` attribute in `systemd.services.ddclient` configuration to include `pkgs.iproute2` when `use`, `usev4`, or `usev6` have the `if` prefix
Date: Sun, 13 Oct 2024 21:44:57 +0000
Message-ID: <348361.patch.a763e3500349@nixpkgs.nixlore.dev>
In-Reply-To: <348361@nixpkgs.nixlore.dev>
References: <348361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348361/commits/a763e3500349b618baa73c23b355370e00c5cc29
X-GitHub-Login: jmir1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ddclient.nix |  2 +-
 pkgs/applications/misc/input-leap/default.nix  | 13 ++++++-------
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
index da76ff5153d6..90a3993df686 100644
--- a/nixos/modules/services/networking/ddclient.nix
+++ b/nixos/modules/services/networking/ddclient.nix
@@ -222,7 +222,7 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
       restartTriggers = lib.optional (cfg.configFile != null) cfg.configFile;
-      path = lib.optional (lib.hasPrefix "if," cfg.use) pkgs.iproute2;
+      path = lib.optional (lib.hasPrefix "if," cfg.use || lib.hasPrefix "if," cfg.usev4 || lib.hasPrefix "if," cfg.usev6) pkgs.iproute2;
 
       serviceConfig = {
         DynamicUser = true;
diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
index 9f40735771fc..f9be36d0f2f7 100644
--- a/pkgs/applications/misc/input-leap/default.nix
+++ b/pkgs/applications/misc/input-leap/default.nix
@@ -19,26 +19,25 @@
 , libportal
 , openssl
 , pkg-config
-, qtbase
-, qttools
+, kdePackages
 , wrapGAppsHook3
 }:
 
 mkDerivation rec {
   pname = "input-leap";
-  version = "unstable-2023-12-27";
+  version = "v3.0.1";
 
   src = fetchFromGitHub {
     owner = "input-leap";
     repo = "input-leap";
-    rev = "ecf1fb6645af7b79e6ea984d3c9698ca0ab6f391";
-    hash = "sha256-TEv1xR1wUG3wXNATLLIZKOtW05X96wsPNOlE77OQK54=";
+    rev = "v3.0.1";
+    hash = "sha256-YF9WqIaI5SuLwU8KbN22kndJUG5eHoqy1mk8Yte0suE=";
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ pkg-config cmake wrapGAppsHook3 qttools ];
+  nativeBuildInputs = [ pkg-config cmake wrapGAppsHook3 kdePackages.qttools ];
   buildInputs = [
-    curl qtbase avahi
+    curl kdePackages.qtbase avahi
     libX11 libXext libXtst libXinerama libXrandr libXdmcp libICE libSM
   ] ++ lib.optionals withLibei [ libei libportal ];
 
