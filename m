From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] plasticscm-client-core-unwrapped: init at 11.0.16.9791
Date: Fri, 13 Jun 2025 12:50:37 +0000
Message-ID: <416436.patch.745166845936@nixpkgs.nixlore.dev>
In-Reply-To: <416436@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436/commits/745166845936969a21ab8cc66b4dc33ac1e7c564
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix

diff --git a/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix b/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix
new file mode 100644
index 000000000000..f659c730ac34
--- /dev/null
+++ b/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix
@@ -0,0 +1,64 @@
+{
+  dpkg,
+  fetchurl,
+  lib,
+  makeWrapper,
+  stdenvNoCC,
+  writeShellApplication,
+  common-updater-scripts,
+  curl,
+  jc,
+  jq,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "plasticscm-client-core-unwrapped";
+  version = "11.0.16.9791";
+
+  src = fetchurl {
+    url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-client-core_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-NuMY75JnnWVRKBSh/1XYipqc0m+O0vt7lJMVkQyTaNA=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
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
+    name = "update-plasticscm-client-core-unwrapped";
+    runtimeInputs = [
+      common-updater-scripts
+      curl
+      jc
+      jq
+    ];
+    text = ''
+      eval "$(curl -sSL https://www.plasticscm.com/plasticrepo/stable/debian/Packages |
+        jc --pkg-index-deb |
+        jq -r '[.[] | select(.package == "plasticscm-client-core")] | sort_by(.version) | last | @sh "version=\(.version) hash=\(.sha256)"')"
+      # shellcheck disable=SC2154
+      update-source-version plasticscm-client-core-unwrapped "$version" "sha256-$(xxd -r -p <<<"$hash" | base64)"
+    '';
+  });
+
+  meta = {
+    homepage = "https://www.plasticscm.com";
+    description = "SCM by Unity for game development";
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "cm";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ musjj ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
