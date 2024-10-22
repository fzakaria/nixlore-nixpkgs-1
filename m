From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ibis: init at 0.14.0
Date: Tue, 22 Oct 2024 06:04:50 +0000
Message-ID: <350411.patch.8c13d45fcb7f@nixpkgs.nixlore.dev>
In-Reply-To: <350411@nixpkgs.nixlore.dev>
References: <350411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350411/commits/8c13d45fcb7fd5ef0349931f9f576d450e141b37
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibis/package.nix | 60 ++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ib/ibis/package.nix

diff --git a/pkgs/by-name/ib/ibis/package.nix b/pkgs/by-name/ib/ibis/package.nix
new file mode 100644
index 000000000000..fc4f019c29b4
--- /dev/null
+++ b/pkgs/by-name/ib/ibis/package.nix
@@ -0,0 +1,60 @@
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
+  birb,
+  hasl,
+  pango,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ibis";
+  version = "0.14.0";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  src = fetchhg {
+    url = "https://keep.imfreedom.org/ibis/ibis";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-DtRn3+HyahMdpxhkg66NtaXLDgdX8VKPUaEKKe4iO0A=";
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
+    birb
+    hasl
+    pango
+  ];
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  meta = {
+    description = "GObject based IRCv3 library";
+    homepage = "https://keep.imfreedom.org/ibis/ibis";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+})
