From: "JS (normalc/ea)" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qlementine: init at 1.2.2
Date: Fri, 16 May 2025 00:12:40 +0000
Message-ID: <407480.patch.0f33726913e6@nixpkgs.nixlore.dev>
In-Reply-To: <407480@nixpkgs.nixlore.dev>
References: <407480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407480/commits/0f33726913e639ff9d0a0c3ac88aef24b1ad6655
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlementine/package.nix | 54 ++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ql/qlementine/package.nix

diff --git a/pkgs/by-name/ql/qlementine/package.nix b/pkgs/by-name/ql/qlementine/package.nix
new file mode 100644
index 000000000000..b2ab5b9e70de
--- /dev/null
+++ b/pkgs/by-name/ql/qlementine/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qlementine";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "oclero";
+    repo = "qlementine";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-icImLN04Ux+pqWaBTNruCkZC+735vzMz8tzssyCncjI=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+  ];
+
+  dontWrapQtApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern QStyle for desktop Qt6 applications";
+    longDescription = ''
+      A QStyle for desktop Qt6 applications.
+
+      This library contains:
+
+      - A custom QStyle named QlementineStyle, that implements all the
+        necessary API to give a modern look and feel to your Qt
+        application. It's a drop-in replacement for the default QStyle.
+
+      - Lots of utilities to help you write beautiful QWidgets that fits
+        well with the style.
+
+      - A collection of new QWidgets that are missing in Qt's standard
+        collection, such as Switch.
+    '';
+    homepage = "https://oclero.github.io/qlementine/";
+    changelog = "https://github.com/oclero/qlementine/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ normalcea ];
+    platforms = lib.platforms.unix;
+  };
+})
