From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyxel: init at 2.0.1
Date: Sun, 17 Dec 2023 16:49:37 +0000
Message-ID: <275025.patch.7c0bb0be0551@nixpkgs.nixlore.dev>
In-Reply-To: <275025@nixpkgs.nixlore.dev>
References: <275025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275025/commits/7c0bb0be0551af2c2302b6c884cee33b097bc273
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyxel/default.nix          | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyxel/default.nix

diff --git a/pkgs/development/python-modules/pyxel/default.nix b/pkgs/development/python-modules/pyxel/default.nix
new file mode 100644
index 000000000000..c0ffb87a70f1
--- /dev/null
+++ b/pkgs/development/python-modules/pyxel/default.nix
@@ -0,0 +1,57 @@
+{ buildPythonPackage
+, pythonOlder
+, fetchPypi
+, SDL2
+, autoPatchelfHook
+, lib
+, stdenv
+}:
+
+let
+  mk-src = sys: hash: {
+    platform = "manylinux_2_17_${sys}.manylinux2014_${sys}";
+    inherit hash;
+  };
+
+  sources = {
+    "x86_64-linux" = mk-src "x86_64"
+      "sha256-ejxb74E35i/jtye9Xfokk32byJ2kp1Ri4Yf6W6GzKRg=";
+
+    "i686-linux" = mk-src "i686"
+      "sha256-g28prnsXPhaR8yw++Ww8QcFF6LpsIrb9KjBKTujY1Dw=";
+
+    "aarch64-linux" = mk-src "aarch64"
+      "sha256-kX4UksaIxTvromqG8wU/1vDONuWmaKf32HeYB29hUPQ=";
+  };
+in
+buildPythonPackage rec {
+  pname = "pyxel";
+  format = "wheel";
+  version = "2.0.1";
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version format;
+
+    hash = sources.${stdenv.system}.hash;
+    python = "cp37";
+    dist = "cp37";
+    abi = "abi3";
+    platform = sources.${stdenv.system}.platform;
+  };
+
+  buildInputs = [ SDL2 ];
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  doCheck = false;
+  pythonImportsCheck = [ "pyxel" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/kitao/pyxel";
+    description = "Pyxel is a retro game engine for Python.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sigmanificient ];
+    changelog = "https://github.com/kitao/pyxel/tree/v${version}/CHANGELOG.md";
+    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 35ca0d3fd5fe..96a1557fe887 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12078,6 +12078,8 @@ self: super: with self; {
 
   pyxbe = callPackage ../development/python-modules/pyxbe { };
 
+  pyxel = callPackage ../development/python-modules/pyxel { };
+
   pyxdg = callPackage ../development/python-modules/pyxdg { };
 
   pyxeoma = callPackage ../development/python-modules/pyxeoma { };
