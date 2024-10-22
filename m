From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] birb: init at 0.5.0
Date: Tue, 22 Oct 2024 06:04:46 +0000
Message-ID: <350411.patch.0bc6e3550fea@nixpkgs.nixlore.dev>
In-Reply-To: <350411@nixpkgs.nixlore.dev>
References: <350411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350411/commits/0bc6e3550fea20cfacd9e92eda15a85991282859
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/birb/package.nix | 54 ++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/bi/birb/package.nix

diff --git a/pkgs/by-name/bi/birb/package.nix b/pkgs/by-name/bi/birb/package.nix
new file mode 100644
index 000000000000..6ad95ea819d9
--- /dev/null
+++ b/pkgs/by-name/bi/birb/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchhg,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  glib,
+  gi-docgen,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "birb";
+  version = "0.5.0";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  src = fetchhg {
+    url = "https://keep.imfreedom.org/birb/birb";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-KoqTJuLjTdIOygsaHIBgh9ZFBYXle1JtBW3aTgCQAIQ=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    glib
+    gi-docgen
+  ];
+
+  buildInputs = [
+    glib
+    gi-docgen
+  ];
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  meta = {
+    description = "Library of utilities for GLib based applications";
+    homepage = "https://keep.imfreedom.org/birb/birb";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+})
