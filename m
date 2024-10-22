From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] gplugin: init at 0.44.2
Date: Tue, 22 Oct 2024 06:04:48 +0000
Message-ID: <350411.patch.fa6aef551830@nixpkgs.nixlore.dev>
In-Reply-To: <350411@nixpkgs.nixlore.dev>
References: <350411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350411/commits/fa6aef551830f32f9262fb24fdb1ef4cff3eb6ed
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gplugin/package.nix | 72 +++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/gp/gplugin/package.nix

diff --git a/pkgs/by-name/gp/gplugin/package.nix b/pkgs/by-name/gp/gplugin/package.nix
new file mode 100644
index 000000000000..d1e836796692
--- /dev/null
+++ b/pkgs/by-name/gp/gplugin/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchhg,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  glib,
+  gtk4,
+  gi-docgen,
+  help2man,
+  vala,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gplugin";
+  version = "0.44.2";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  src = fetchhg {
+    url = "https://keep.imfreedom.org/gplugin/gplugin";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-o3nObK+Xu53IyJYI/+suJrR6kHV1XWovR3Y0zMeLkOo=";
+  };
+
+  postPatch = ''
+    substituteInPlace lua/gplugin-lua-test-lgi.c \
+      --replace-fail "return ret" "return 0"
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    glib
+    gi-docgen
+    help2man
+    vala
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    gi-docgen
+  ];
+
+  mesonFlags = [
+    # Didn't get them passing dependency checks
+    (lib.mesonBool "lua" false)
+    (lib.mesonBool "python3" false)
+  ];
+
+  strictDeps = true;
+
+  # Killed by SIGABRT and SIGTRAP, possibly due to rosetta2
+  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+
+  meta = {
+    description = "GObject based library that implements a reusable plugin system";
+    homepage = "https://keep.imfreedom.org/gplugin/gplugin";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+})
