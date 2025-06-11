From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rime-ice: init at 2025.04.06
Date: Wed, 11 Jun 2025 09:24:34 +0000
Message-ID: <415799.patch.66bdeb21acc4@nixpkgs.nixlore.dev>
In-Reply-To: <415799@nixpkgs.nixlore.dev>
References: <415799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415799/commits/66bdeb21acc4a748b78cb2904ea667698a9345e1
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-ice/package.nix | 61 ++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ri/rime-ice/package.nix

diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
new file mode 100644
index 000000000000..6d60c45f14b6
--- /dev/null
+++ b/pkgs/by-name/ri/rime-ice/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rime-ice";
+  version = "2025.04.06";
+
+  src = fetchFromGitHub {
+    owner = "iDvel";
+    repo = "rime-ice";
+    tag = finalAttrs.version;
+    hash = "sha256-s3r8cdEliiPnKWs64Wgi0rC9Ngl1mkIrLnr2tIcyXWw=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    rm -rf others README.md .git*
+
+    mv default.yaml rime_ice_suggestion.yaml
+
+    mkdir -p $out/share
+    cp -r . $out/share/rime-data
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Actively maintained simplified Chinese dictionary with full and double pinyin support";
+    longDescription = ''
+      Rime-Ice (雾凇拼音) provides a comprehensive, ready-to-use configuration.
+      It includes full Pinyin and popular Double Pinyin layouts,
+      a well-maintained open-source dictionary,
+      and a wide range of extended features.
+
+      To enable the upstream `default.yaml`
+      (provided as `rime_ice_suggestion.yaml`),
+      add the following to your `default.custom.yaml`:
+
+      ```yaml
+      patch:
+        __include: rime_ice_suggestion:/
+      ```
+    '';
+    homepage = "https://github.com/iDvel/rime-ice";
+    changelog = "https://github.com/iDvel/rime-ice/blob/main/others/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      xddxdd
+      moraxyc
+      luochen1990
+      wrvsrx
+    ];
+  };
+})
