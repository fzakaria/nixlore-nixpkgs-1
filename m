From: "PowerUser64" <blake@blakenorth.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gef: migrate to by-name
Date: Wed, 16 Oct 2024 03:31:51 +0000
Message-ID: <348948.patch.df8dab41852e@nixpkgs.nixlore.dev>
In-Reply-To: <348948@nixpkgs.nixlore.dev>
References: <348948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348948/commits/df8dab41852ed94a35680082eea7428c9a5e8902
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gef/package.nix             | 84 +++++++++++++++++++++
 pkgs/development/tools/misc/gef/default.nix | 84 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 84 insertions(+), 86 deletions(-)
 create mode 100644 pkgs/by-name/ge/gef/package.nix
 delete mode 100644 pkgs/development/tools/misc/gef/default.nix

diff --git a/pkgs/by-name/ge/gef/package.nix b/pkgs/by-name/ge/gef/package.nix
new file mode 100644
index 000000000000..fd3071a08175
--- /dev/null
+++ b/pkgs/by-name/ge/gef/package.nix
@@ -0,0 +1,84 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeWrapper
+, gdb
+, python3
+, bintools-unwrapped
+, file
+, ps
+, git
+, coreutils
+}:
+
+let
+  pythonPath = with python3.pkgs; makePythonPath [
+    keystone-engine
+    unicorn
+    capstone
+    ropper
+  ];
+
+in stdenv.mkDerivation rec {
+  pname = "gef";
+  version = "2024.06";
+
+  src = fetchFromGitHub {
+    owner = "hugsy";
+    repo = "gef";
+    rev = version;
+    sha256 = "sha256-fo8hC2T2WDcG0MQffPm2QBPR89EPiqctkUJC40PeyWg=";
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/share/gef
+    cp gef.py $out/share/gef
+    makeWrapper ${gdb}/bin/gdb $out/bin/gef \
+      --add-flags "-q -x $out/share/gef/gef.py" \
+      --set NIX_PYTHONPATH ${pythonPath} \
+      --prefix PATH : ${lib.makeBinPath [
+        python3
+        bintools-unwrapped # for readelf
+        file
+        ps
+      ]}
+  '';
+
+  nativeCheckInputs = [
+    gdb
+    file
+    ps
+    git
+    python3
+    python3.pkgs.pytest
+    python3.pkgs.pytest-xdist
+    python3.pkgs.keystone-engine
+    python3.pkgs.unicorn
+    python3.pkgs.capstone
+    python3.pkgs.ropper
+  ];
+  checkPhase = ''
+    # Skip some tests that require network access.
+    sed -i '/def test_cmd_shellcode_get(self):/i \ \ \ \ @unittest.skip(reason="not available in sandbox")' tests/runtests.py
+    sed -i '/def test_cmd_shellcode_search(self):/i \ \ \ \ @unittest.skip(reason="not available in sandbox")' tests/runtests.py
+
+    # Patch the path to /bin/ls.
+    sed -i 's+/bin/ls+${coreutils}/bin/ls+g' tests/runtests.py
+
+    # Run the tests.
+    make test
+  '';
+
+  meta = with lib; {
+    description = "Modern experience for GDB with advanced debugging features for exploit developers & reverse engineers";
+    mainProgram = "gef";
+    homepage = "https://github.com/hugsy/gef";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ freax13 ];
+  };
+}
diff --git a/pkgs/development/tools/misc/gef/default.nix b/pkgs/development/tools/misc/gef/default.nix
deleted file mode 100644
index fd3071a08175..000000000000
--- a/pkgs/development/tools/misc/gef/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, makeWrapper
-, gdb
-, python3
-, bintools-unwrapped
-, file
-, ps
-, git
-, coreutils
-}:
-
-let
-  pythonPath = with python3.pkgs; makePythonPath [
-    keystone-engine
-    unicorn
-    capstone
-    ropper
-  ];
-
-in stdenv.mkDerivation rec {
-  pname = "gef";
-  version = "2024.06";
-
-  src = fetchFromGitHub {
-    owner = "hugsy";
-    repo = "gef";
-    rev = version;
-    sha256 = "sha256-fo8hC2T2WDcG0MQffPm2QBPR89EPiqctkUJC40PeyWg=";
-  };
-
-  dontBuild = true;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out/share/gef
-    cp gef.py $out/share/gef
-    makeWrapper ${gdb}/bin/gdb $out/bin/gef \
-      --add-flags "-q -x $out/share/gef/gef.py" \
-      --set NIX_PYTHONPATH ${pythonPath} \
-      --prefix PATH : ${lib.makeBinPath [
-        python3
-        bintools-unwrapped # for readelf
-        file
-        ps
-      ]}
-  '';
-
-  nativeCheckInputs = [
-    gdb
-    file
-    ps
-    git
-    python3
-    python3.pkgs.pytest
-    python3.pkgs.pytest-xdist
-    python3.pkgs.keystone-engine
-    python3.pkgs.unicorn
-    python3.pkgs.capstone
-    python3.pkgs.ropper
-  ];
-  checkPhase = ''
-    # Skip some tests that require network access.
-    sed -i '/def test_cmd_shellcode_get(self):/i \ \ \ \ @unittest.skip(reason="not available in sandbox")' tests/runtests.py
-    sed -i '/def test_cmd_shellcode_search(self):/i \ \ \ \ @unittest.skip(reason="not available in sandbox")' tests/runtests.py
-
-    # Patch the path to /bin/ls.
-    sed -i 's+/bin/ls+${coreutils}/bin/ls+g' tests/runtests.py
-
-    # Run the tests.
-    make test
-  '';
-
-  meta = with lib; {
-    description = "Modern experience for GDB with advanced debugging features for exploit developers & reverse engineers";
-    mainProgram = "gef";
-    homepage = "https://github.com/hugsy/gef";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ freax13 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d60050bd692d..cd90cae8e8ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7802,8 +7802,6 @@ with pkgs;
 
   gdmap = callPackage ../tools/system/gdmap { };
 
-  gef = callPackage ../development/tools/misc/gef { };
-
   gelasio = callPackage ../data/fonts/gelasio { };
 
   gemget = callPackage ../tools/networking/gemget { };
