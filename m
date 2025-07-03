From: "vanadium5000" <vanadium5000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waybar-lyric: init at 0.10.0
Date: Thu, 03 Jul 2025 13:41:16 +0000
Message-ID: <422096.patch.9f0ba6c169f7@nixpkgs.nixlore.dev>
In-Reply-To: <422096@nixpkgs.nixlore.dev>
References: <422096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422096/commits/9f0ba6c169f7875622a43662d1668ab2dc869d2d
X-GitHub-Login: Vanadium5000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed package.nix

Squashed commits

Added maintainer script & changed hash
---
 pkgs/by-name/wa/waybar-lyric/package.nix | 40 ++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/wa/waybar-lyric/package.nix

diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
new file mode 100644
index 000000000000..becf0b8f5fd9
--- /dev/null
+++ b/pkgs/by-name/wa/waybar-lyric/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "waybar-lyric";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "Nadim147c";
+    repo = "waybar-lyric";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RqUaak9MH7lE1ez8T+UKm2Eqk0ImePPubfFExNpZqM8=";
+  };
+
+  vendorHash = "sha256-DBtSC+ePl6dvHqB10FyeojnYoT3mmsWAnbs/lZLibl8=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  versionCheckKeepEnvironment = [ "XDG_CACHE_HOME" ];
+  preInstallCheck = ''
+    # ERROR Failed to find cache directory
+    export XDG_CACHE_HOME=$(mktemp -d)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Waybar module for displaying song lyrics";
+    homepage = "https://github.com/Nadim147c/waybar-lyric";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "waybar-lyric";
+    maintainers = with lib.maintainers; [ vanadium5000 ];
+    platforms = lib.platforms.linux;
+  };
+})
