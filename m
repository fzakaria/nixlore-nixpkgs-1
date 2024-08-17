From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ryokucha: init at 0.3.1
Date: Sat, 17 Aug 2024 07:41:03 +0000
Message-ID: <335307.patch.048692c8c01d@nixpkgs.nixlore.dev>
In-Reply-To: <335307@nixpkgs.nixlore.dev>
References: <335307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335307/commits/048692c8c01d9dfe8380e36796a43fabda063f94
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryokucha/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ry/ryokucha/package.nix

diff --git a/pkgs/by-name/ry/ryokucha/package.nix b/pkgs/by-name/ry/ryokucha/package.nix
new file mode 100644
index 000000000000..35ab71b0111b
--- /dev/null
+++ b/pkgs/by-name/ry/ryokucha/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  gtk4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ryokucha";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "ryonakano";
+    repo = "ryokucha";
+    rev = finalAttrs.version;
+    hash = "sha256-bmN8ZiFjUXtWMrZz7BJtO/9TMjcc4d3x8EpFvhvsewY=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [ gtk4 ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "GTK4 library that includes customized widgets";
+    homepage = "https://github.com/ryonakano/ryokucha";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+})
