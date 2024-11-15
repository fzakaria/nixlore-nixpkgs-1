From: "Christoph Hollizeck" <christoph.hollizeck@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfa: 2.60.2 -> 2.61.0
Date: Fri, 15 Nov 2024 12:49:54 +0000
Message-ID: <356168.patch.e6eee7e53868@nixpkgs.nixlore.dev>
In-Reply-To: <356168@nixpkgs.nixlore.dev>
References: <356168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356168/commits/e6eee7e5386888258cee66f0b48a586eecbd1dfc
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyfa/package.nix | 86 +++++++++++++++++++++++++++++---
 1 file changed, 78 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index bf9785d49468..e7bb1c0cb11d 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -1,21 +1,91 @@
 {
   lib,
-  appimageTools,
-  fetchurl,
+  python3Packages,
+  fetchFromGitHub,
+
+  # dependecies
+  webkitgtk_4_1,
+  python312,
 }:
 let
-  version = "2.60.2";
+  version = "2.61.0";
 in
-appimageTools.wrapType2 {
+python3Packages.buildPythonApplication rec {
   inherit version;
   pname = "pyfa";
+  pyproject = false;
 
-  src = fetchurl {
-    name = "pyfa-appimage-${version}";
-    url = "https://github.com/pyfa-org/Pyfa/releases/download/v${version}/pyfa-v${version}-linux.AppImage";
-    hash = "sha256-6doetQ6E1Occ/SqewfxRqPEX1MnUuFomm+8VmetIz4Y=";
+  src = fetchFromGitHub {
+    owner = "pyfa-org";
+    repo = "Pyfa";
+    rev = "v${version}";
+    hash = "sha256-VSuRQugUODc+LbhKbzsA09pnqPEIAt0pQS2An/p7r9A=";
   };
 
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    wxpython
+    logbook
+    matplotlib
+    dateutil
+    requests
+    sqlalchemy_1_4
+    cryptography
+    markdown2
+    beautifulsoup4
+    pyaml
+    roman
+    numpy
+    python-jose
+    requests-cache
+
+    # non python dependency
+    webkitgtk_4_1
+  ];
+
+  preBuild = ''
+    cat > setup.py << EOF
+    from setuptools import setup
+
+    setup(
+      name='${pname}',
+      version='${version}',
+      scripts=[
+        '${pname}.py',
+      ],
+      package_dir=' ',
+      packages=setuptools.find_packages(),
+    )
+    EOF
+
+    touch __init__.py
+  '';
+
+  installPhase = ''
+    PYTHONDONTWRITEBYTECODE=1 ${python312}/bin/python3 db_update.py
+
+    install -dm755 $out/bin/pyfa
+    install -Dm755 pyfa.py $out/bin/pyfa
+
+    install -Dm644 config.py $out/bin/pyfa
+    install -Dm644 db_update.py $out/bin/pyfa
+    install -Dm644 eve.db $out/bin/pyfa
+    install -Dm644 README.md $out/bin/pyfa
+    install -Dm644 version.yml $out/bin/pyfa
+
+    cp -a eos $out/bin/pyfa
+    cp -a graphs $out/bin/pyfa
+    cp -a gui $out/bin/pyfa
+    cp -a imgs $out/bin/pyfa
+    cp -a service $out/bin/pyfa
+    cp -a utils $out/bin/pyfa
+  '';
+
+  doCheck = false;
+
   meta = {
     description = "Python fitting assistant, cross-platform fitting tool for EVE Online";
     homepage = "https://github.com/pyfa-org/Pyfa";
