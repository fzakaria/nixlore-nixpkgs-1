From: "dr56ekgbb" <dr56ekgbb@mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mihomo-party: init at 1.4.5
Date: Sat, 28 Sep 2024 21:41:26 +0000
Message-ID: <345189.patch.6068907aa3ee@nixpkgs.nixlore.dev>
In-Reply-To: <345189@nixpkgs.nixlore.dev>
References: <345189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345189/commits/6068907aa3ee6e87a540722b21e25f91f6aa4351
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 79 ++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/mi/mihomo-party/package.nix

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
new file mode 100644
index 000000000000..66584bcbfa69
--- /dev/null
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  wrapGAppsHook3,
+  autoPatchelfHook,
+  nss,
+  nspr,
+  alsa-lib,
+  openssl,
+  webkitgtk,
+  udev,
+  libayatana-appindicator,
+  libGL,
+}:
+let
+  pname = "mihomo-party";
+  version = "1.4.5";
+  src = fetchurl {
+    url = "https://github.com/mihomo-party-org/mihomo-party/releases/download/v${version}/mihomo-party-linux-${version}-amd64.deb";
+    hash = "sha256-O332nt2kgpDGY84S78Tx2PGUw1Pyj80ab2ZE3woYm4Y=";
+  };
+in
+stdenv.mkDerivation {
+  inherit pname version src;
+
+  nativeBuildInputs = [
+    dpkg
+    wrapGAppsHook3
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    nss
+    nspr
+    alsa-lib
+    openssl
+    webkitgtk
+    stdenv.cc.cc.lib
+  ];
+
+  runtimeDependencies = map lib.getLib [
+    udev
+    libayatana-appindicator
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -r opt/mihomo-party usr/share $out
+    substituteInPlace $out/share/applications/mihomo-party.desktop \
+      --replace-fail "/opt/mihomo-party/mihomo-party" "mihomo-party"
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    mkdir $out/bin
+    makeWrapper $out/mihomo-party/mihomo-party $out/bin/mihomo-party \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libGL
+        ]
+      }"
+  '';
+
+  meta = {
+    description = "Another Mihomo GUI";
+    homepage = "https://github.com/mihomo-party-org/mihomo-party";
+    mainProgram = "mihomo-party";
+    platforms = with lib.platforms; linux ++ darwin;
+    broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ aucub ];
+  };
+}
