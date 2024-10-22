From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] hasl: init at 0.4.0
Date: Tue, 22 Oct 2024 06:04:49 +0000
Message-ID: <350411.patch.fb009943e68c@nixpkgs.nixlore.dev>
In-Reply-To: <350411@nixpkgs.nixlore.dev>
References: <350411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350411/commits/fb009943e68c90aa1c9fc3899d8aa7f1c3d0c162
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hasl/package.nix | 56 ++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ha/hasl/package.nix

diff --git a/pkgs/by-name/ha/hasl/package.nix b/pkgs/by-name/ha/hasl/package.nix
new file mode 100644
index 000000000000..70d7fcdbc2f2
--- /dev/null
+++ b/pkgs/by-name/ha/hasl/package.nix
@@ -0,0 +1,56 @@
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
+  libidn,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hasl";
+  version = "0.4.0";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  src = fetchhg {
+    url = "https://keep.imfreedom.org/hasl/hasl";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-BYgVTtPn7GSGsC4eH0eDGnrGE4+rA8K0P9JiML9JcC4=";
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
+    libidn
+  ];
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  meta = {
+    description = "Hassle-free Authentication and Security Layer client library";
+    homepage = "https://keep.imfreedom.org/hasl/hasl";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+})
