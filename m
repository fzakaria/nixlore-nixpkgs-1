From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hlsdk-portable: init at 2.4
Date: Mon, 24 Feb 2025 10:21:35 +0000
Message-ID: <384728.patch.41aa2a6e4b82@nixpkgs.nixlore.dev>
In-Reply-To: <384728@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728/commits/41aa2a6e4b829916e95cf928fa3320fd8714e5ee
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hl/hlsdk-portable/package.nix | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/hl/hlsdk-portable/package.nix

diff --git a/pkgs/by-name/hl/hlsdk-portable/package.nix b/pkgs/by-name/hl/hlsdk-portable/package.nix
new file mode 100644
index 000000000000..01ebf0d48921
--- /dev/null
+++ b/pkgs/by-name/hl/hlsdk-portable/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  wafHook,
+  python3,
+}:
+
+stdenv.mkDerivation {
+  pname = "hlsdk-portable";
+
+  # Taken from build script: https://github.com/FWGS/hlsdk-portable/blob/afe7d33e15c75fa61fc5a8e287bc484146e7c377/wscript#L10
+  version = "2.4";
+
+  src = fetchFromGitHub {
+    owner = "FWGS";
+    repo = "hlsdk-portable";
+    fetchSubmodules = true;
+    rev = "afe7d33e15c75fa61fc5a8e287bc484146e7c377";
+    hash = "sha256-lR5otfTur9yRcyAt/NkcCIYcqsMg2QQ+EdkA8o18vA0=";
+  };
+
+  nativeBuildInputs = [
+    python3
+    wafHook
+  ];
+
+  dontAddPrefix = true;
+
+  wafConfigureFlags = [ "-T release" ] ++ lib.optionals stdenv.buildPlatform.is64bit [ "-8" ];
+
+  wafInstallFlags = [ "--destdir=${placeholder "out"}" ];
+
+  meta = {
+    homepage = "https://github.com/FWGS/hlsdk-portable";
+    description = "Portable crossplatform Half-Life SDK for GoldSource and Xash3D engines";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ r4v3n6101 ];
+  };
+}
