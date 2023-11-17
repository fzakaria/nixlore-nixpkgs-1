From: "8aed" <8aed@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4-layer-shell: init at 1.0.2
Date: Fri, 17 Nov 2023 16:13:27 +0000
Message-ID: <268131.patch.002b2e129044@nixpkgs.nixlore.dev>
In-Reply-To: <268131@nixpkgs.nixlore.dev>
References: <268131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268131/commits/002b2e129044a622f939344ea5b5f8d54ce3a505
X-GitHub-Login: 8aed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add gtk4-layer-shell, a C library for using the Layer Shell wayland
protocol with GTK4. This derivation is directly inspired from
gtk-layer-shell, removing some patches that are not needed anymore.
---
 pkgs/by-name/gt/gtk4-layer-shell/package.nix | 65 ++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/gt/gtk4-layer-shell/package.nix

diff --git a/pkgs/by-name/gt/gtk4-layer-shell/package.nix b/pkgs/by-name/gt/gtk4-layer-shell/package.nix
new file mode 100644
index 000000000000..32a831058906
--- /dev/null
+++ b/pkgs/by-name/gt/gtk4-layer-shell/package.nix
@@ -0,0 +1,65 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, gtk-doc
+, docbook-xsl-nons
+, docbook_xml_dtd_43
+, wayland-scanner
+, wayland
+, gtk4
+, gobject-introspection
+, vala
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtk4-layer-shell";
+  version = "1.0.2";
+
+  outputs = [ "out" "dev" "devdoc" ];
+  outputBin = "devdoc"; # for demo
+
+  src = fetchFromGitHub {
+    owner = "wmww";
+    repo = "gtk4-layer-shell";
+    rev = "v${version}";
+    sha256 = "sha256-decjPkFkYy7kIjyozsB7BEmw33wzq1EQyIBrxO36984=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    gtk-doc
+    docbook-xsl-nons
+    docbook_xml_dtd_43
+    vala
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    wayland
+    gtk4
+  ];
+
+  mesonFlags = [
+    "-Ddocs=true"
+    "-Dexamples=true"
+  ];
+
+  meta = with lib; {
+    description = "Unsafe bindings and a safe wrapper for gtk4-layer-shell, automatically generated from a .gir file ";
+    license = licenses.mit;
+    maintainers = with maintainers; [ _8aed ];
+    platforms = platforms.linux;
+  };
+}
