From: "Felix Albrigtsen" <felix@albrigtsen.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlclient: init at 4.17.0
Date: Tue, 17 Sep 2024 11:43:18 +0000
Message-ID: <342516.patch.d006d68c42ab@nixpkgs.nixlore.dev>
In-Reply-To: <342516@nixpkgs.nixlore.dev>
References: <342516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342516/commits/d006d68c42ab729af705d29b4f17735e6620be4f
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Stefan Paul Noack <stefan@noack.fi>
Co-authored-by: SCOTT-HAMILTON <sgn.hamilton+github@protonmail.com>
---
 pkgs/by-name/tl/tlclient/package.nix | 79 ++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/tl/tlclient/package.nix

diff --git a/pkgs/by-name/tl/tlclient/package.nix b/pkgs/by-name/tl/tlclient/package.nix
new file mode 100644
index 000000000000..a789d391ccbe
--- /dev/null
+++ b/pkgs/by-name/tl/tlclient/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  alsa-lib,
+  libX11,
+  pcsclite,
+  testers,
+}:
+
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    version = "4.17.0";
+    buildNum = "3543";
+  in
+  {
+    pname = "tlclient";
+    version = "${version}-${buildNum}";
+
+    src = fetchurl {
+      url = "https://www.cendio.com/downloads/clients/tl-${finalAttrs.version}-client-linux-dynamic-x86_64.tar.gz";
+      hash = "sha256-7pl97xGNFwSDpWMpBvkz/bfMsWquVsJVGB+feWJvRQY=";
+    };
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+    ];
+
+    buildInputs = [
+      alsa-lib
+      libX11
+      pcsclite
+    ];
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out"
+      cp -R lib "$out/"
+      cp -R lib/tlclient/share "$out/"
+
+      install -Dm644 "lib/tlclient/EULA.txt" "$out/share/licenses/tlclient/EULA.txt"
+      install -m644 "lib/tlclient/open_source_licenses.txt" "$out/share/licenses/tlclient/open_source_licenses.txt"
+      substituteInPlace "$out/share/applications/thinlinc-client.desktop" \
+        --replace-fail "/opt/thinlinc/bin/" ""
+
+      install -Dm644 "etc/tlclient.conf" "$out/etc/tlclient.conf"
+      install -Dm755 bin/tlclient* -t "$out/bin"
+      install -Dm644 "lib/tlclient/thinlinc_128.png" "$out/share/icons/hicolor/128x128/apps/thinlinc-client.png"
+
+      runHook postInstall
+    '';
+
+    passthru.tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      version = "${version} build ${buildNum}";
+    };
+
+    meta = {
+      description = "Linux remote desktop client built on open source technology";
+      license = {
+        fullName = "Cendio End User License Agreement 3.2";
+        url = "https://www.cendio.com/thinlinc/docs/legal/eula";
+        free = false;
+      };
+      homepage = "https://www.cendio.com/";
+      changelog = "https://www.cendio.com/thinlinc/docs/relnotes/${version}/";
+      maintainers = with lib.maintainers; [ felixalbrigtsen ];
+      platforms = with lib.platforms; linux ++ darwin ++ windows;
+      broken = !(stdenv.isLinux && stdenv.isx86_64);
+      mainProgram = "tlclient";
+    };
+  }
+)
