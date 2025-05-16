From: "JS (normalc/ea)" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qlementine-icons: init at 1.8.1
Date: Fri, 16 May 2025 00:12:41 +0000
Message-ID: <407480.patch.a4142360117a@nixpkgs.nixlore.dev>
In-Reply-To: <407480@nixpkgs.nixlore.dev>
References: <407480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407480/commits/a4142360117a0b3466c45ee6c6c740ad871aae55
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlementine-icons/package.nix | 49 ++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ql/qlementine-icons/package.nix

diff --git a/pkgs/by-name/ql/qlementine-icons/package.nix b/pkgs/by-name/ql/qlementine-icons/package.nix
new file mode 100644
index 000000000000..e577ee139fdc
--- /dev/null
+++ b/pkgs/by-name/ql/qlementine-icons/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qlementine-icons";
+  version = "1.8.1";
+
+  src = fetchFromGitHub {
+    owner = "oclero";
+    repo = "qlementine-icons";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b6krWtDCQjJRzzkFNYLt33iSSQHm1UZ3AedXrzRrDTs=";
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
+    description = "Vector icon set for modern desktop Qt5/Qt6 applications";
+    longDescription = ''
+      An icon set aimed to be used in conjunction with the Qlementine Qt library.
+
+      This icon set provides icons as requested by the Freedesktop
+      standard, and vastly expands it, in 16×16 pixels.
+
+      The icons are in SVG format, so can be scaled to any size without
+      loosing any quality. However, they've been designed to be used in
+      `16×16` pixels, to be pixel-perfect.
+    '';
+    homepage = "https://github.com/oclero/qlementine-icons";
+    changelog = "https://github.com/oclero/qlementine-icons/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ normalcea ];
+    platforms = lib.platforms.unix;
+  };
+})
