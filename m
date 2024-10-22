From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] seagull: init at 0.5.0
Date: Tue, 22 Oct 2024 06:04:51 +0000
Message-ID: <350411.patch.06ee99089463@nixpkgs.nixlore.dev>
In-Reply-To: <350411@nixpkgs.nixlore.dev>
References: <350411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350411/commits/06ee99089463f8a810b1c257558c20c262b23962
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seagull/package.nix | 49 +++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/se/seagull/package.nix

diff --git a/pkgs/by-name/se/seagull/package.nix b/pkgs/by-name/se/seagull/package.nix
new file mode 100644
index 000000000000..a29173e19d43
--- /dev/null
+++ b/pkgs/by-name/se/seagull/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchhg,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  gi-docgen,
+  glib,
+  sqlite,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "seagull";
+  version = "0.5.0";
+
+  src = fetchhg {
+    url = "https://keep.imfreedom.org/seagull/seagull";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-SXpyRO23s3xzDQ2kUbwsVaIhba7R0EAbQaojm6PBvgw=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    gi-docgen
+  ];
+
+  buildInputs = [
+    glib
+    sqlite
+    gi-docgen
+  ];
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  meta = {
+    description = "GObject binding for SQLite3";
+    homepage = "https://keep.imfreedom.org/seagull/seagull";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+})
