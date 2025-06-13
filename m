From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] plasticscm-theme: init at 11.0.16.9791
Date: Fri, 13 Jun 2025 12:50:36 +0000
Message-ID: <416436.patch.a16cbbed9175@nixpkgs.nixlore.dev>
In-Reply-To: <416436@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436/commits/a16cbbed917543f4dcaed3561eb7bd503a1ff663
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasticscm-theme/package.nix | 61 ++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasticscm-theme/package.nix

diff --git a/pkgs/by-name/pl/plasticscm-theme/package.nix b/pkgs/by-name/pl/plasticscm-theme/package.nix
new file mode 100644
index 000000000000..98b50427ffce
--- /dev/null
+++ b/pkgs/by-name/pl/plasticscm-theme/package.nix
@@ -0,0 +1,61 @@
+{
+  dpkg,
+  fetchurl,
+  lib,
+  stdenvNoCC,
+  writeShellApplication,
+  common-updater-scripts,
+  curl,
+  jc,
+  jq,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "plasticscm-theme";
+  version = "11.0.16.9791";
+
+  src = fetchurl {
+    url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-theme_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-sInKMW6KoUNZ/06+E8MTGyVtOd+8wFLPrFibNw/DYQ0=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+  ];
+
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r opt usr/share $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "update-plasticscm-theme";
+    runtimeInputs = [
+      common-updater-scripts
+      curl
+      jc
+      jq
+    ];
+    text = ''
+      eval "$(curl -sSL https://www.plasticscm.com/plasticrepo/stable/debian/Packages |
+        jc --pkg-index-deb |
+        jq -r '[.[] | select(.package == "plasticscm-theme")] | sort_by(.version) | last | @sh "version=\(.version) hash=\(.sha256)"')"
+      # shellcheck disable=SC2154
+      update-source-version plasticscm-theme "$version" "sha256-$(xxd -r -p <<<"$hash" | base64)"
+    '';
+  });
+
+  meta = {
+    homepage = "https://www.plasticscm.com";
+    description = "SCM by Unity for game development";
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ musjj ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
