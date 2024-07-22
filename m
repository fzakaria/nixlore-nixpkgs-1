From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mce: init at 1.10.9 (broken paths)
Date: Mon, 22 Jul 2024 22:26:28 +0000
Message-ID: <329261.patch.cb94134da787@nixpkgs.nixlore.dev>
In-Reply-To: <329261@nixpkgs.nixlore.dev>
References: <329261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329261/commits/cb94134da7870af3e5511d36b9e1021cf77ef412
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mce/package.nix | 44 +++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/mc/mce/package.nix

diff --git a/pkgs/by-name/mc/mce/package.nix b/pkgs/by-name/mc/mce/package.nix
new file mode 100644
index 000000000000..8daf472e07f9
--- /dev/null
+++ b/pkgs/by-name/mc/mce/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+
+  dbus,
+  dbus-glib,
+  glib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mce";
+  version = "1.10.9";
+
+  src = fetchFromGitHub {
+    owner = "maemo-leste";
+    repo = "mce";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-W0seXFNlUq1+XtaeXQUzGXDnKgUQC45gryCF0wb9bBk=";
+  };
+
+  prePatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "/etc/mce" "???"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    dbus-glib
+    glib
+  ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ simganificient ];
+    license = lib.licenses.gpl2;
+  };
+})
