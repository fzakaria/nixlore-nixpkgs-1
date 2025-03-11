From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libcmatrix: init at 0.0.3
Date: Tue, 11 Mar 2025 18:14:16 +0000
Message-ID: <389041.patch.7e555fc8fd2a@nixpkgs.nixlore.dev>
In-Reply-To: <389041@nixpkgs.nixlore.dev>
References: <389041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389041/commits/7e555fc8fd2af557ab5a62ed425c0744e52ac04e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcmatrix/package.nix | 52 ++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/li/libcmatrix/package.nix

diff --git a/pkgs/by-name/li/libcmatrix/package.nix b/pkgs/by-name/li/libcmatrix/package.nix
new file mode 100644
index 000000000000..4994dfe8697d
--- /dev/null
+++ b/pkgs/by-name/li/libcmatrix/package.nix
@@ -0,0 +1,52 @@
+{
+  fetchFromGitLab,
+  glib,
+  json-glib,
+  lib,
+  libgcrypt,
+  libsecret,
+  libsoup_3,
+  meson,
+  ninja,
+  olm,
+  pkg-config,
+  sqlite,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libcmatrix";
+  version = "0.0.3";
+
+  src = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "Librem5";
+    repo = "libcmatrix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Usaqkb6zClVtYCL1VUv4iNeKs2GZECO9sOdPk3N8iLM=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    json-glib
+    libgcrypt
+    libsecret
+    libsoup_3
+    olm
+    sqlite
+  ];
+
+  meta = {
+    changelog = "https://source.puri.sm/Librem5/libcmatrix/-/blob/${finalAttrs.src.tag}/NEWS";
+    description = "Matrix protocol library written in C using GObject";
+    homepage = "https://source.puri.sm/Librem5/libcmatrix";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+})
