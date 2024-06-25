From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvls: init at 20.1
Date: Tue, 25 Jun 2024 05:59:59 +0000
Message-ID: <322332.patch.ec29b0cb0f72@nixpkgs.nixlore.dev>
In-Reply-To: <322332@nixpkgs.nixlore.dev>
References: <322332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322332/commits/ec29b0cb0f72be10fb489493b664f69738b2e6cf
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: worldofpeace <worldofpeace@protonmail.ch>
---
 pkgs/by-name/gv/gvls/package.nix | 86 ++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/gv/gvls/package.nix

diff --git a/pkgs/by-name/gv/gvls/package.nix b/pkgs/by-name/gv/gvls/package.nix
new file mode 100644
index 000000000000..655c41db602e
--- /dev/null
+++ b/pkgs/by-name/gv/gvls/package.nix
@@ -0,0 +1,86 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  fetchpatch,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  vala,
+  jsonrpc-glib,
+  json-glib,
+  gtk3,
+  pango,
+  gtksourceview3,
+  libgee,
+  vala-lint,
+  gobject-introspection,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gvls";
+  version = "20.1";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "esodan";
+    repo = "gvls";
+    rev = "gvls-${finalAttrs.version}";
+    hash = "sha256-Hpn1osUDxK7+P9Yxcp+3Gw8XJ7jC5C9wRa++0QLp7oM=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook3
+  ];
+
+  patches = [
+    # https://gitlab.gnome.org/esodan/gvls/-/merge_requests/14
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/esodan/gvls/-/commit/35930cc5797f3834491dae837d996371a751c7de.patch";
+      hash = "sha256-tDAWLhOCJ+t0UaFEZD9EZKrSI/4FzhE4sZtelx+/wF0=";
+    })
+  ];
+
+  mesonFlags = [ "-Dvapidir=${placeholder "out"}/share" ];
+
+  buildInputs = [
+    glib
+    gtk3
+    gtksourceview3
+    json-glib
+    jsonrpc-glib
+    libgee
+    pango
+  ];
+  # Tests fail, probably they need http support not available inside the
+  # sandbox
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    vala
+    vala-lint
+  ];
+
+  meta = {
+    description = "Language Server Provider for Vala";
+    homepage = "https://gitlab.gnome.org/esodan/gvls";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = (with lib.maintainers; [
+      johnrtitor
+    ]) ++ lib.teams.gnome.members;
+    platforms = lib.platforms.linux;
+  };
+})
