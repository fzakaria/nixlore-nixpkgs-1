From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] supernote-tool: init at 0.4.3
Date: Mon, 16 Oct 2023 02:43:39 +0000
Message-ID: <261311.patch.d0ed2391be90@nixpkgs.nixlore.dev>
In-Reply-To: <261311@nixpkgs.nixlore.dev>
References: <261311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261311/commits/d0ed2391be90b82d8bf097a97c3788e74dc0702a
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supernote-tool/package.nix | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/su/supernote-tool/package.nix

diff --git a/pkgs/by-name/su/supernote-tool/package.nix b/pkgs/by-name/su/supernote-tool/package.nix
new file mode 100644
index 000000000000..b63724079869
--- /dev/null
+++ b/pkgs/by-name/su/supernote-tool/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+let
+  pname = "supernote-tool";
+  version = "0.4.3";
+in
+python3.pkgs.buildPythonApplication {
+  inherit pname version;
+  format = "pyproject";
+  disabled = python3.pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "jya-dev";
+    repo = "supernote-tool";
+    rev = "v${version}";
+    hash = "sha256-mtFkxur61sXEbwu/erKAOzxSkQM8jJXlKvE49W976do=";
+  };
+
+  nativeBuildInputs = with python3.pkgs; [ setuptools hatchling ];
+  propagatedBuildInputs = with python3.pkgs; [
+    colour
+    pillow
+    potracer
+    pypng
+    svglib
+    svgwrite
+  ];
+
+  meta = with lib; {
+    description = "Unofficial python tool for Supernote";
+    license = licenses.asl20;
+    homepage = "https://github.com/jya-dev/supernote-tool";
+    maintainers = with maintainers; [ jfvillablanca ];
+    mainProgram = "supernote-tool";
+    platforms = platforms.all;
+  };
+}
