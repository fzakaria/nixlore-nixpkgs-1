From: "AveryanAlex" <alex@averyan.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cassette: init at 0.2.0
Date: Wed, 10 Jul 2024 23:31:01 +0000
Message-ID: <326213.patch.a4472dc7ab49@nixpkgs.nixlore.dev>
In-Reply-To: <326213@nixpkgs.nixlore.dev>
References: <326213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326213/commits/a4472dc7ab496888cd3449c72617efaf510c7787
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cassette/package.nix | 68 ++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ca/cassette/package.nix

diff --git a/pkgs/by-name/ca/cassette/package.nix b/pkgs/by-name/ca/cassette/package.nix
new file mode 100644
index 000000000000..49b5a07a9ab2
--- /dev/null
+++ b/pkgs/by-name/ca/cassette/package.nix
@@ -0,0 +1,68 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, vala
+, pkg-config
+, blueprint-compiler
+, desktop-file-utils
+, wrapGAppsHook4
+, gtk4
+, libadwaita
+, libsoup_3
+, json-glib
+, sqlite
+, libgee
+, libxml2
+, gst_all_1
+, webkitgtk_6_0
+, glib-networking
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cassette";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Rirusha";
+    repo = "Cassette";
+    rev = "ver-${version}";
+    hash = "sha256-x9BRoLXrCO/7pI392MbO6m39rmpiOdCcp+pOLG6+k/s=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    vala
+    pkg-config
+    blueprint-compiler
+    desktop-file-utils
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    libsoup_3
+    json-glib
+    sqlite
+    libgee
+    libxml2
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    webkitgtk_6_0
+    glib-networking
+  ];
+
+  meta = with lib; {
+    description = "GTK4/Adwaita application that allows you to use Yandex Music service on Linux operating systems";
+    homepage = "https://github.com/Rirusha/Cassette";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ averyanalex ];
+    platforms = platforms.linux;
+    mainProgram = "cassette";
+  };
+}
