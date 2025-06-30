From: "STSchiff" <6112968+chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kurve: init at 0.4.0
Date: Mon, 30 Jun 2025 21:57:52 +0000
Message-ID: <421352.patch.7d3feb1b6a42@nixpkgs.nixlore.dev>
In-Reply-To: <421352@nixpkgs.nixlore.dev>
References: <421352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421352/commits/7d3feb1b6a426b6622e30b85c739355c28ad45a9
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kurve/package.nix | 54 +++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ku/kurve/package.nix

diff --git a/pkgs/by-name/ku/kurve/package.nix b/pkgs/by-name/ku/kurve/package.nix
new file mode 100644
index 000000000000..0bb705321c0a
--- /dev/null
+++ b/pkgs/by-name/ku/kurve/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  kdePackages,
+  cava,
+  python3,
+  qt6,
+}:
+let
+  pythonEnv = python3.withPackages (ps: [ ps.websockets ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kurve";
+  version = "0.4.0";
+  dontWrapQtApps = true;
+
+  src = fetchFromGitHub {
+    owner = "luisbocanegra";
+    repo = "kurve";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ra+ySuvBqmVOTD8TlWDJklXYuwXPb/2a3BSY+gQMiiA=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    # Substitute Qt Websocket paths in QML files to ensure they work with Nix
+    substituteInPlace package/contents/ui/components/ProcessMonitorFallback.qml --replace-fail "import QtWebSockets 1.9" "import \"file:${qt6.qtwebsockets}/lib/qt-6/qml/QtWebSockets\""
+
+    # Set cava path so it gets discovered by nix as runtime dependency
+    substituteInPlace package/contents/ui/Cava.qml --replace-fail "cava" "${cava}/bin/cava"
+    substituteInPlace package/contents/ui/FullRepresentation.qml --replace-fail "cava -v" "${cava}/bin/cava -v"
+
+    # Set python path so it gets discovered by nix as runtime dependency
+    substituteInPlace package/contents/ui/tools/commandMonitor --replace-fail "#!/usr/bin/env python3" "#!${pythonEnv}/bin/python3"
+
+    mkdir -p $out/share/plasma/plasmoids/luisbocanegra.audio.visualizer
+    cp -r package/* $out/share/plasma/plasmoids/luisbocanegra.audio.visualizer
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "KDE Plasma widget displaying CAVA audio visualizations.";
+    homepage = "https://github.com/luisbocanegra/kurve";
+    changelog = "https://github.com/luisbocanegra/kurve/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ chrisheib ];
+    inherit (kdePackages.kwindowsystem.meta) platforms;
+  };
+})
