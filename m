From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libtrawldb: init at 0.1-3
Date: Mon, 10 Mar 2025 09:15:34 +0000
Message-ID: <388642.patch.2f5b5aaf118e@nixpkgs.nixlore.dev>
In-Reply-To: <388642@nixpkgs.nixlore.dev>
References: <388642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388642/commits/2f5b5aaf118edaeca01e722ed1447aa48a5e5158
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtrawldb/package.nix | 67 ++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/li/libtrawldb/package.nix

diff --git a/pkgs/by-name/li/libtrawldb/package.nix b/pkgs/by-name/li/libtrawldb/package.nix
new file mode 100644
index 000000000000..144bdd1f9301
--- /dev/null
+++ b/pkgs/by-name/li/libtrawldb/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  cmake,
+  json-glib,
+  gettext,
+  gobject-introspection,
+  intltool,
+  gtk3,
+  tinysparql,
+  vala,
+  libgee,
+  gtk-layer-shell,
+  glib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libtrawldb";
+  version = "0.1-3";
+
+  src = fetchFromGitHub {
+    owner = "regolith-linux";
+    repo = "libtrawldb";
+    rev = "v${version}";
+    hash = "sha256-MqneoDFemBFf4PdX/hEfOB6ml4Rtjb1HF4R5QXfwiYE=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    cmake
+    ninja
+    json-glib
+    gettext
+    gobject-introspection
+    intltool
+    gtk3
+    tinysparql
+    vala
+    libgee
+    gtk-layer-shell
+    glib
+  ];
+
+  installPhase = ''
+    mkdir -p $out
+    meson install --destdir $out
+    ninja 
+    mkdir -p $out/lib
+    cp -r $out/usr/lib $out
+    cp -r $out/nix/store/*/* $out
+    rm -rf $out/nix
+  '';
+
+  meta = {
+    description = "C bindings for trawl";
+    homepage = "https://github.com/regolith-linux/libtrawldb";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ sandptel ];
+    mainProgram = "libtrawldb";
+    platforms = lib.platforms.linux;
+  };
+}
