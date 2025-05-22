From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] newelle: init at 0.9.7
Date: Thu, 22 May 2025 02:59:28 +0000
Message-ID: <409626.patch.364a4d0d44b6@nixpkgs.nixlore.dev>
In-Reply-To: <409626@nixpkgs.nixlore.dev>
References: <409626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409626/commits/364a4d0d44b67261462dd162f31f7fb2b93bf271
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newelle/package.nix | 104 ++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/ne/newelle/package.nix

diff --git a/pkgs/by-name/ne/newelle/package.nix b/pkgs/by-name/ne/newelle/package.nix
new file mode 100644
index 000000000000..e226ca62f03b
--- /dev/null
+++ b/pkgs/by-name/ne/newelle/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  gobject-introspection,
+  desktop-file-utils,
+  libadwaita,
+  vte-gtk4,
+  gsettings-desktop-schemas,
+  gtksourceview5,
+  lsb-release,
+  bash,
+  ffmpeg,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "newelle";
+  version = "0.9.7";
+  pyproject = false; # uses meson
+
+  src = fetchFromGitHub {
+    owner = "qwersyk";
+    repo = "Newelle";
+    tag = version;
+    hash = "sha256-h0dWjnUqWcPdSbR60HF2KvQxUyYeR3qHf2GMHt/kSm0=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/utility/pip.py \
+      --replace-fail "# Manage pip path locking" "return None"
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    gobject-introspection
+    wrapGAppsHook4
+    desktop-file-utils
+    pkg-config
+  ];
+
+  buildInputs = [
+    libadwaita
+    vte-gtk4
+    gsettings-desktop-schemas
+    gtksourceview5
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    libxml2
+    pydub
+    gtts
+    speechrecognition
+    numpy
+    matplotlib
+    pylatexenc
+    pyaudio
+    pip-install-test
+    newspaper3k
+    tiktoken
+    openai
+    ollama
+    llama-index-core
+    llama-index-readers-file
+    google-genai
+    anthropic
+  ];
+
+  strictDeps = true;
+
+  postInstallCheck = ''
+    mesonCheckPhase
+  '';
+
+  dontWrapGApps = true;
+
+  makeWrapperArgs = [
+    "\${gappsWrapperArgs[@]}"
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        lsb-release
+        bash
+        ffmpeg
+      ]
+    }"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/qwersyk/Newelle";
+    description = "Ultimate Virtual Assistant";
+    mainProgram = "newelle";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+}
