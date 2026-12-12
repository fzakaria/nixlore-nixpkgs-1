From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-themes-candlelight: init at 1.0.0
Date: Sat, 12 Dec 2026 14:47:28 +0000
Message-ID: <601384.patch.0e7fe5f0c497@nixpkgs.nixlore.dev>
In-Reply-To: <601384@nixpkgs.nixlore.dev>
References: <601384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601384/commits/0e7fe5f0c497706a41fdd19864331cd47241411c
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fc/fcitx5-themes-candlelight/package.nix  | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-themes-candlelight/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-themes-candlelight/package.nix b/pkgs/by-name/fc/fcitx5-themes-candlelight/package.nix
new file mode 100644
index 000000000000..c57b59887e9a
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-themes-candlelight/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+  jdupes,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fcitx5-themes-candlelight";
+  version = "1.0.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "thep0y";
+    repo = "fcitx5-themes-candlelight";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Aca8JZxhdNjr/g2oRDWHsnj8mm+jvlEaxYRqCR4sU60=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ jdupes ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d "$out/share/fcitx5/themes"
+    cp -r autumn winter spring summer transparent-green green macOS-* $out/share/fcitx5/themes/
+    jdupes --quiet --link-soft --recurse $out/share
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minimalist skin for fcitx5";
+    homepage = "https://github.com/thep0y/fcitx5-themes-candlelight";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Holiu618 ];
+    platforms = lib.platforms.all;
+  };
+})
