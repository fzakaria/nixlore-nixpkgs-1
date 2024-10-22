From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] xeme: init at 0-unstable-2025-07-10
Date: Tue, 22 Oct 2024 06:04:47 +0000
Message-ID: <350411.patch.92e9808b64f1@nixpkgs.nixlore.dev>
In-Reply-To: <350411@nixpkgs.nixlore.dev>
References: <350411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350411/commits/92e9808b64f17646228d5f915387ea7a7b78c8df
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xeme/package.nix | 56 ++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/xe/xeme/package.nix

diff --git a/pkgs/by-name/xe/xeme/package.nix b/pkgs/by-name/xe/xeme/package.nix
new file mode 100644
index 000000000000..d4bf82b2edf7
--- /dev/null
+++ b/pkgs/by-name/xe/xeme/package.nix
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
+  birb,
+}:
+
+stdenv.mkDerivation {
+  pname = "xeme";
+  version = "0-unstable-2025-07-10";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  src = fetchhg {
+    url = "https://keep.imfreedom.org/xeme/xeme";
+    rev = "b33ce037eeb8";
+    hash = "sha256-tn5lr6svNSI0bl45ywIiRkMhb739PWU6Tce99XFvcWw=";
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
+  ];
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  meta = {
+    description = "High level XMPP parsing library based on GObjects";
+    homepage = "https://keep.imfreedom.org/xeme/xeme";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+}
