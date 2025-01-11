From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libspiel: init at 1.0.3
Date: Sat, 11 Jan 2025 00:18:05 +0000
Message-ID: <372795.patch.f610cf47efbc@nixpkgs.nixlore.dev>
In-Reply-To: <372795@nixpkgs.nixlore.dev>
References: <372795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372795/commits/f610cf47efbc94b3ce72c1f9deb03459f322e0dc
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/project-spiel/libspiel
---
 pkgs/by-name/li/libspiel/package.nix | 67 ++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/li/libspiel/package.nix

diff --git a/pkgs/by-name/li/libspiel/package.nix b/pkgs/by-name/li/libspiel/package.nix
new file mode 100644
index 000000000000..5b67872a4b09
--- /dev/null
+++ b/pkgs/by-name/li/libspiel/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  gobject-introspection,
+  gi-docgen,
+  glib,
+  gst_all_1,
+  libspeechprovider,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libspiel";
+  version = "1.0.3";
+
+  outputs = [
+    "out"
+    "dev"
+    # "devdoc"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "project-spiel";
+    repo = "libspiel";
+    rev = "SPIEL_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-brxSRfQD71BWeoQ4bZILxyiFZY31uU8b5e/qCZ/AxPk=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+    gobject-introspection
+    gi-docgen
+  ];
+
+  buildInputs = [
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    libspeechprovider
+  ];
+
+  propagatedBuildInputs = [
+    glib
+  ];
+
+  strictDeps = true;
+
+  # postFixup = ''
+  #   # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+  #   moveToOutput "share/doc" "$devdoc"
+  # '';
+
+  meta = {
+    description = "Speech synthesis client library";
+    homepage = "https://github.com/project-spiel/libspiel";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ jtojnar ];
+    mainProgram = "spiel";
+    platforms = lib.platforms.unix;
+  };
+})
