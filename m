From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dangerzone: init at 0.5.0
Date: Mon, 27 Nov 2023 03:25:04 +0000
Message-ID: <270336.patch.0ef0481ffa2b@nixpkgs.nixlore.dev>
In-Reply-To: <270336@nixpkgs.nixlore.dev>
References: <270336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270336/commits/0ef0481ffa2b76a79d0efe3b73ed92b5fa94a558
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dangerzone/package.nix        | 59 +++++++++++++++++++
 .../da/dangerzone/patch-resource-path.patch   | 26 ++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/da/dangerzone/package.nix
 create mode 100644 pkgs/by-name/da/dangerzone/patch-resource-path.patch

diff --git a/pkgs/by-name/da/dangerzone/package.nix b/pkgs/by-name/da/dangerzone/package.nix
new file mode 100644
index 000000000000..acdce0b0b01a
--- /dev/null
+++ b/pkgs/by-name/da/dangerzone/package.nix
@@ -0,0 +1,59 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "dangerzone";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "freedomofpress";
+    repo = "dangerzone";
+    rev = "v${version}";
+    hash = "sha256-t1KgdK5RsMu08cIEijJ5aag1dYMwlAXBQffo9SfS/Ss=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.poetry-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    appdirs
+    click
+    colorama
+    markdown
+    packaging
+    pyside6
+    pyxdg
+    requests
+  ];
+
+  patches = [
+    # patch resource path to look in $out instead of the python library path
+    ./patch-resource-path.patch
+  ];
+
+  resourcePath = "${placeholder "out"}/share";
+
+  postPatch = ''
+    substituteAllInPlace dangerzone/util.py
+  '';
+
+  postInstall = ''
+    cp -r $src/share $out/
+  '';
+
+  pythonImportsCheck = [ "dangerzone" ];
+
+  meta = {
+    description = "Take potentially dangerous PDFs, office documents, or images and convert them to safe PDFs";
+    homepage = "https://github.com/freedomofpress/dangerzone";
+    changelog = "https://github.com/freedomofpress/dangerzone/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eclairevoyant ];
+    mainProgram = "dangerzone";
+  };
+}
diff --git a/pkgs/by-name/da/dangerzone/patch-resource-path.patch b/pkgs/by-name/da/dangerzone/patch-resource-path.patch
new file mode 100644
index 000000000000..25475b8b60bf
--- /dev/null
+++ b/pkgs/by-name/da/dangerzone/patch-resource-path.patch
@@ -0,0 +1,26 @@
+From bc3dc0b63f7e4f029f8fce25891d2ce9724dfd80 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?=C3=A9clairevoyant?=
+ <848000+eclairevoyant@users.noreply.github.com>
+Date: Sun, 26 Nov 2023 21:58:38 -0500
+Subject: [PATCH] patch resource path
+
+---
+ dangerzone/util.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/dangerzone/util.py b/dangerzone/util.py
+index e19a174..cc37128 100644
+--- a/dangerzone/util.py
++++ b/dangerzone/util.py
+@@ -37,7 +37,7 @@ def get_resource_path(filename: str) -> str:
+             app_path = bin_path.parent.parent
+             prefix = app_path.joinpath("Resources", "share")
+         elif platform.system() == "Linux":
+-            prefix = pathlib.Path(sys.prefix).joinpath("share", "dangerzone")
++            prefix = pathlib.Path("@resourcePath@")
+         elif platform.system() == "Windows":
+             exe_path = pathlib.Path(sys.executable)
+             dz_install_path = exe_path.parent
+-- 
+2.42.0
+
