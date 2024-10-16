From: "Borja Clemente" <borja.clemente@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoenv: init at 2024-10-16
Date: Wed, 16 Oct 2024 14:52:19 +0000
Message-ID: <349058.patch.20cf89b1dfc7@nixpkgs.nixlore.dev>
In-Reply-To: <349058@nixpkgs.nixlore.dev>
References: <349058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349058/commits/20cf89b1dfc7bae28716e747727bd0124a6f48c0
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Borja Clemente <borja.clemente@gmail.com>
---
 nixos/modules/programs/autoenv.nix  | 32 ++++++++++++++++++++++++++
 pkgs/by-name/au/autoenv/package.nix | 35 +++++++++++++++++++++++++++++
 2 files changed, 67 insertions(+)
 create mode 100644 nixos/modules/programs/autoenv.nix
 create mode 100644 pkgs/by-name/au/autoenv/package.nix

diff --git a/nixos/modules/programs/autoenv.nix b/nixos/modules/programs/autoenv.nix
new file mode 100644
index 000000000000..53fae8863356
--- /dev/null
+++ b/nixos/modules/programs/autoenv.nix
@@ -0,0 +1,32 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.autoenv;
+in
+{
+  options = {
+    programs.autoenv = {
+      enable = lib.mkEnableOption "autoenv";
+      package = lib.mkPackageOption pkgs "autoenv" { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.autoenv ];
+
+    programs = {
+      zsh.interactiveShellInit = ''
+        source ${cfg.package}/share/autoenv/activate.sh
+      '';
+
+      bash.interactiveShellInit = ''
+        source ${cfg.package}/share/autoenv/activate.sh
+      '';
+    };
+  };
+}
diff --git a/pkgs/by-name/au/autoenv/package.nix b/pkgs/by-name/au/autoenv/package.nix
new file mode 100644
index 000000000000..687ac797971b
--- /dev/null
+++ b/pkgs/by-name/au/autoenv/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "autoenv";
+  version = "0-unstable-2024-10-16";
+
+  src = fetchFromGitHub {
+    owner = "hyperupcall";
+    repo = "autoenv";
+    rev = "90241f182d6a7c96e9de8a25c1eccaf2a2d1b43a";
+    hash = "sha256-vZrsMPhuu+xPVAww04nKyoOl7k0upvpIaxeMrCikDio=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share
+    cp -R $src $out/share/autoenv
+    chmod +x $out/share/autoenv
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Per-directory shell environments sourced from .env file";
+    homepage = "https://github.com/hyperupcall/autoenv";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ clebs ];
+  };
+})
