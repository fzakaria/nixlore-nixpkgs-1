From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bavarder: init at 1.0.0-unstable-2024-03-23
Date: Wed, 21 Feb 2024 22:41:08 +0000
Message-ID: <290501.patch.c198ae7f9ea4@nixpkgs.nixlore.dev>
In-Reply-To: <290501@nixpkgs.nixlore.dev>
References: <290501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290501/commits/c198ae7f9ea47af96b8b57c39284c9a19b29c8ea
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bavarder/package.nix | 72 ++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ba/bavarder/package.nix

diff --git a/pkgs/by-name/ba/bavarder/package.nix b/pkgs/by-name/ba/bavarder/package.nix
new file mode 100644
index 000000000000..5f2bbb90ce92
--- /dev/null
+++ b/pkgs/by-name/ba/bavarder/package.nix
@@ -0,0 +1,72 @@
+{ appstream-glib
+, blueprint-compiler
+, desktop-file-utils
+, fetchFromGitHub
+, gettext
+, gtk4
+, gtksourceview5
+, lib
+, libadwaita
+, libportal
+, meson
+, ninja
+, pkg-config
+, python3Packages
+, wrapGAppsHook4
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "bavarder";
+  version = "1.0.0-unstable-2024-03-23";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "Bavarder";
+    repo = "Bavarder";
+    rev = "bb6ca168f875e4f320fdd5d1eaf2d92d5a55bfa3";
+    hash = "sha256-vwuynsTjTajPTLr4mxufGSyulwEjknhuJJsmPjNisTA=";
+  };
+
+  patches = [
+    # Removes gpt4all support. It would be lots of work to package it properly
+    # and we already have ollama with working ROCm + CUDA in nixpkgs.
+    "${src}/0001-remove-gpt4all-support.patch"
+  ];
+
+  nativeBuildInputs = [
+    appstream-glib
+    blueprint-compiler
+    desktop-file-utils
+    gettext
+    gtk4
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtksourceview5
+    libadwaita
+    libportal
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    babel
+    gst-python
+    lxml
+    openai
+    pillow
+    pygobject3
+    requests
+  ];
+
+  meta = with lib; {
+    description = "Chit-chat with an AI";
+    homepage = "https://github.com/Bavarder/Bavarder";
+    license = with licenses; [ gpl3Only ];
+    mainProgram = "bavarder";
+    maintainers = with maintainers; [ surfaceflinger ];
+    platforms = platforms.linux;
+  };
+}
