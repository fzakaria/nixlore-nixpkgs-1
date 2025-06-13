From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] plasticscm-client-gui-unwrapped: init at 11.0.16.9791
Date: Fri, 13 Jun 2025 12:50:39 +0000
Message-ID: <416436.patch.566a01c547fe@nixpkgs.nixlore.dev>
In-Reply-To: <416436@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436/commits/566a01c547fe3cd2c496bb114cfd9753cc2b1c53
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasticscm-client-gui-unwrapped/package.nix

diff --git a/pkgs/by-name/pl/plasticscm-client-gui-unwrapped/package.nix b/pkgs/by-name/pl/plasticscm-client-gui-unwrapped/package.nix
new file mode 100644
index 000000000000..7e0755e219f5
--- /dev/null
+++ b/pkgs/by-name/pl/plasticscm-client-gui-unwrapped/package.nix
@@ -0,0 +1,62 @@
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
+  pname = "plasticscm-client-gui-unwrapped";
+  version = "11.0.16.9791";
+
+  src = fetchurl {
+    url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-client-gui_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-sSabW3j9h9uNQSwWKvAH+3D9lRWvMRYcuITDonD7Inw=";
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
+    cp -r opt usr/{share,bin} $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "update-plasticscm-client-gui-unwrapped";
+    runtimeInputs = [
+      common-updater-scripts
+      curl
+      jc
+      jq
+    ];
+    text = ''
+      eval "$(curl -sSL https://www.plasticscm.com/plasticrepo/stable/debian/Packages |
+        jc --pkg-index-deb |
+        jq -r '[.[] | select(.package == "plasticscm-client-gui")] | sort_by(.version) | last | @sh "version=\(.version) hash=\(.sha256)"')"
+      # shellcheck disable=SC2154
+      update-source-version plasticscm-client-gui-unwrapped "$version" "sha256-$(xxd -r -p <<<"$hash" | base64)"
+    '';
+  });
+
+  meta = {
+    homepage = "https://www.plasticscm.com";
+    description = "SCM by Unity for game development";
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "plasticgui";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ musjj ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
