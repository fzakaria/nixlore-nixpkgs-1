From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librnd: init at 4.3.2
Date: Sun, 15 Jun 2025 08:04:08 +0000
Message-ID: <416900.patch.8ba1f5725086@nixpkgs.nixlore.dev>
In-Reply-To: <416900@nixpkgs.nixlore.dev>
References: <416900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416900/commits/8ba1f5725086e974d93caf4c87027183f476e6ef
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librnd/package.nix | 74 ++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/li/librnd/package.nix

diff --git a/pkgs/by-name/li/librnd/package.nix b/pkgs/by-name/li/librnd/package.nix
new file mode 100644
index 000000000000..45b992ec6dfa
--- /dev/null
+++ b/pkgs/by-name/li/librnd/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gtk4,
+  libGLU,
+  libepoxy,
+  motif,
+  gd,
+  # similar as debian
+  # https://salsa.debian.org/electronics-team/ringdove-eda/librnd/-/blob/debian/debian/rules
+  librndBuildIn ? [
+    "script" # optionally requires 'fungw', not packaged
+    "diag_rnd"
+    "lib_gensexpr"
+    "hid_batch"
+    "lib_portynet"
+    "lib_exp_text"
+    "import_pixmap_pnm"
+    "lib_hid_common"
+    "lib_hid_gl"
+  ],
+  librndPlugin ? [
+    "lib_wget"
+    "lib_gtk4_common"
+    "import_pixmap_gd"
+    "hid_lesstif"
+    "hid_gtk4_gl"
+    "irc"
+    "lib_exp_pixmap"
+  ],
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "librnd";
+  version = "4.3.2";
+
+  # Error: unknown argument bindir
+  # outputs = [ "out" "dev" "doc" ];
+
+  src = fetchurl {
+    url = "http://repo.hu/projects/librnd/releases/librnd-${finalAttrs.version}.tar.gz";
+    hash = "sha256-MSuQDeRtSgKboQ4viIxNKfvY+IhWqKQFucMArAOKgYU=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    gtk4
+    libGLU
+    libepoxy
+    motif
+    gd
+  ];
+
+  configureFlags =
+    (lib.map (x: "--buildin-${x}") librndBuildIn) ++ (lib.map (x: "--plugin-${x}") librndPlugin);
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    inherit librndBuildIn librndPlugin;
+  };
+
+  meta = {
+    description = "Flexible, modular two-dimensional CAD engine";
+    homepage = "http://www.repo.hu/projects/librnd";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    teams = [ lib.teams.ngi ];
+    platforms = lib.platforms.unix;
+  };
+})
