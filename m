From: "Artur Manuel" <amad@atl.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rose-pine-kvantum: init at unstable-2025-03-26
Date: Sun, 13 Apr 2025 02:45:39 +0000
Message-ID: <398265.patch.faf2530eb262@nixpkgs.nixlore.dev>
In-Reply-To: <398265@nixpkgs.nixlore.dev>
References: <398265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398265/commits/faf2530eb26206f93c7be9cc4e907e716a85d608
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a new package: `rose-pine-kvantum-unstable-2025-03-26`.

This package provides a Rose-Pine theme for Kvantum.
---
 pkgs/by-name/ro/rose-pine-kvantum/package.nix | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ro/rose-pine-kvantum/package.nix

diff --git a/pkgs/by-name/ro/rose-pine-kvantum/package.nix b/pkgs/by-name/ro/rose-pine-kvantum/package.nix
new file mode 100644
index 000000000000..ea0b6a3ed42c
--- /dev/null
+++ b/pkgs/by-name/ro/rose-pine-kvantum/package.nix
@@ -0,0 +1,36 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  lib,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rose-pine-kvantum";
+  version = "0-unstable-2025-03-26";
+
+  src = fetchFromGitHub {
+    owner = "rose-pine";
+    repo = "kvantum";
+    rev = "5a51f5892ba752088dee062a6188b9f0bb59324b";
+    hash = "sha256-lUO3Bg9+KbPkllKu2sv9ueV1dcZu4qRn32N/+4+2B4A=";
+  };
+
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/Kvantum/themes
+    for i in $(find . -iname "*.tar.gz"); do
+        tar -xf $i -C $out/share/Kvantum/themes
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Kvantum-themes based on Rose Pine";
+    homepage = "https://github.com/rose-pine/kvantum";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ amadaluzia ];
+    license = lib.licenses.unfree; # rose-pine/kvantum#1
+  };
+})
