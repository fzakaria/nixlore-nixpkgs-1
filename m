From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plakativ: init at 0.5.3
Date: Sat, 04 Jan 2025 17:30:32 +0000
Message-ID: <370914.patch.2d53678b816c@nixpkgs.nixlore.dev>
In-Reply-To: <370914@nixpkgs.nixlore.dev>
References: <370914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370914/commits/2d53678b816c133ceb94d9a9178c25b8a24f1735
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plakativ/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/pl/plakativ/package.nix

diff --git a/pkgs/by-name/pl/plakativ/package.nix b/pkgs/by-name/pl/plakativ/package.nix
new file mode 100644
index 000000000000..fc82f1708345
--- /dev/null
+++ b/pkgs/by-name/pl/plakativ/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  guiSupport ? true,
+}:
+let
+  pname = "plakativ";
+  version = "0.5.3";
+in
+python3Packages.buildPythonApplication {
+  inherit pname version;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-6TvMznd5obkn/gsQTyZ6Pc/dF55I53987EbuSNAlY58=";
+  };
+
+  dependencies =
+    with python3Packages;
+    [
+      pymupdf
+    ]
+    ++ lib.optional guiSupport tkinter;
+
+  meta = {
+    description = "Convert a PDF into a large poster that can be printed on multiple smaller pages";
+    mainProgram = "plakativ";
+    homepage = "https://gitlab.mister-muffin.de/josch/plakativ";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ marcin-serwin ];
+  };
+}
