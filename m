From: "sandptel" <sandeeppatel626735@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulsemeeter: init at 1.2.14
Date: Thu, 13 Mar 2025 07:14:58 +0000
Message-ID: <389441.patch.3e9bf474d456@nixpkgs.nixlore.dev>
In-Reply-To: <389441@nixpkgs.nixlore.dev>
References: <389441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389441/commits/3e9bf474d4563765adacec283b200e12db945a2e
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulsemeeter/package.nix | 71 +++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/pu/pulsemeeter/package.nix

diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
new file mode 100644
index 000000000000..b3e35ed126d6
--- /dev/null
+++ b/pkgs/by-name/pu/pulsemeeter/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  libappindicator,
+  libpulseaudio,
+  gobject-introspection,
+  wrapGAppsHook4,
+  ladspaPlugins,
+  bash,
+# noise-suppression-for-voice,
+# pulse-vumeter,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "pulsemeeter";
+  version = "1.2.14";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "theRealCarneiro";
+    repo = "pulsemeeter";
+    tag = "v${version}";
+    hash = "sha256-QTXVE5WvunsjLS8I1rgX34BW1mT1UY+cRxURwXiQp5A=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+  ];
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    bash
+    libappindicator
+    libpulseaudio
+  ];
+
+  dependencies = with python3.pkgs; [
+    pulsectl
+    pygobject3
+  ];
+
+  pythonImportsCheck = [
+    "pulsemeeter"
+  ];
+
+  dontWrapGApps = true;
+  # Arguments to be passed to `makeWrapper`, only used by buildPython*
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postPatch = ''
+    substituteInPlace scripts/pmctl \
+      --replace-fail '/usr/lib/ladspa' '${ladspaPlugins}/lib/ladspa' \
+      --replace-fail " '/usr/local/lib/ladspa'" ""
+  '';
+
+  meta = {
+    description = "Replicating voicemeeter routing functionalities in linux with pulseaudio";
+    homepage = "https://github.com/theRealCarneiro/pulsemeeter";
+    changelog = "https://github.com/theRealCarneiro/pulsemeeter/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sandptel ];
+    mainProgram = "pulsemeeter";
+  };
+}
