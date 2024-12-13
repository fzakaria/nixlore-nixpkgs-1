From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nezha-theme-nazhua: init at 0.4.19
Date: Fri, 13 Dec 2024 07:08:10 +0000
Message-ID: <364820.patch.351126875500@nixpkgs.nixlore.dev>
In-Reply-To: <364820@nixpkgs.nixlore.dev>
References: <364820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364820/commits/351126875500889be8f2d2064b9a305a7f849c4f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ne/nezha-theme-nazhua/package.nix | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ne/nezha-theme-nazhua/package.nix

diff --git a/pkgs/by-name/ne/nezha-theme-nazhua/package.nix b/pkgs/by-name/ne/nezha-theme-nazhua/package.nix
new file mode 100644
index 000000000000..19497aaf5d1d
--- /dev/null
+++ b/pkgs/by-name/ne/nezha-theme-nazhua/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  yarnConfigHook,
+  yarnBuildHook,
+  yarnInstallHook,
+  fetchYarnDeps,
+  nodejs,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "nezha-theme-nazhua";
+  version = "0.4.19";
+
+  src = fetchFromGitHub {
+    owner = "hi2shark";
+    repo = "nazhua";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0104g2HldjMDvd4F9krhx7h6qLiYmzQ2cRprvFJcZeU=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-Wy4xtLjDNkBLeESJCbfq9GhT0mSTAfGBN0A3oHX5BuE=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    # Needed for executing package.json scripts
+    nodejs
+  ];
+
+  # Copied from .github/workflows/release.yml
+  env = {
+    VITE_NEZHA_VERSION = "v1";
+    VITE_SARASA_TERM_SC_USE_CDN = "1";
+    VITE_USE_CDN = "1";
+    VITE_CDN_LIB_TYPE = "jsdelivr";
+  };
+
+  dontNpmInstall = true;
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nezha monitoring theme called Nazhua";
+    changelog = "https://github.com/hi2shark/nazhua/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/hi2shark/nazhua";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+})
