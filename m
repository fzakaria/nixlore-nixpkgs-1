From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sherlock: move to pkgs/by-name
Date: Tue, 21 May 2024 12:58:33 +0000
Message-ID: <313395.patch.13d520c2dfb1@nixpkgs.nixlore.dev>
In-Reply-To: <313395@nixpkgs.nixlore.dev>
References: <313395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313395/commits/13d520c2dfb1ec1a2a1ba54b363ec02f3ede5ece
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sh/sherlock/fix-sherlock-bin-test.patch   | 19 ++++
 pkgs/by-name/sh/sherlock/package.nix          | 90 +++++++++++++++++++
 pkgs/tools/security/sherlock/default.nix      | 90 -------------------
 .../sherlock/fix-sherlock-bin-test.patch      | 19 ----
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 109 insertions(+), 111 deletions(-)
 create mode 100644 pkgs/by-name/sh/sherlock/fix-sherlock-bin-test.patch
 create mode 100644 pkgs/by-name/sh/sherlock/package.nix
 delete mode 100644 pkgs/tools/security/sherlock/default.nix
 delete mode 100644 pkgs/tools/security/sherlock/fix-sherlock-bin-test.patch

diff --git a/pkgs/by-name/sh/sherlock/fix-sherlock-bin-test.patch b/pkgs/by-name/sh/sherlock/fix-sherlock-bin-test.patch
new file mode 100644
index 000000000000..29bd66bc4d2c
--- /dev/null
+++ b/pkgs/by-name/sh/sherlock/fix-sherlock-bin-test.patch
@@ -0,0 +1,19 @@
+commit 34d1da31d87d90beae1dacd303ab166cecbd2baa
+Author: Lein Matsumaru <applePrincess@applePrincess.io>
+Date:   Tue May 21 12:22:12 2024 +0000
+
+    b
+
+diff --git a/tests/sherlock_interactives.py b/tests/sherlock_interactives.py
+index d0424af..59c7bd2 100644
+--- a/tests/sherlock_interactives.py
++++ b/tests/sherlock_interactives.py
+@@ -10,7 +10,7 @@ class Interactives:
+         if platform.system == "Windows":
+             command:str = f"py -m sherlock {args}"
+         else:
+-            command:str = f"sherlock {args}"
++            command:str = f"@sherlockBin@ {args}"
+ 
+         proc_out:str = ""
+         try:
diff --git a/pkgs/by-name/sh/sherlock/package.nix b/pkgs/by-name/sh/sherlock/package.nix
new file mode 100644
index 000000000000..cdf40eacedae
--- /dev/null
+++ b/pkgs/by-name/sh/sherlock/package.nix
@@ -0,0 +1,90 @@
+{ lib
+, fetchFromGitHub
+, makeWrapper
+, python3
+, unstableGitUpdater
+, poetry
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "sherlock";
+  version = "0-unstable-2024-06-09";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "sherlock-project";
+    repo = "sherlock";
+    rev = "d678908c00f16c7f6c44efc0357cef713fa96739";
+    hash = "sha256-XAXDqbdHQta9OiupbPmmyp3TK1VLtDQ7CadsOei/6rs=";
+  };
+
+  patches = [
+    # Avoid hardcoding sherlock
+    ./fix-sherlock-bin-test.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace tests/sherlock_interactives.py \
+      --replace @sherlockBin@ "$out/bin/sherlock"
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    certifi
+    colorama
+    pandas
+    pysocks
+    requests
+    requests-futures
+    stem
+    torrequest
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share
+    cp -R ./sherlock $out/share
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper ${python3.interpreter} $out/bin/sherlock \
+      --add-flags "-m" \
+      --add-flags "sherlock" \
+      --prefix PYTHONPATH : "$PYTHONPATH:$out/share"
+  '';
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+    poetry
+    poetry-core
+    jsonschema
+    openpyxl
+    stem
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "stem"
+  ];
+
+  pytestFlagsArray = [
+    "-m"
+    "'not online'"
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = with lib; {
+    homepage = "https://sherlock-project.github.io/";
+    description = "Hunt down social media accounts by username across social networks";
+    license = licenses.mit;
+    mainProgram = "sherlock";
+    maintainers = with maintainers; [ applePrincess ];
+  };
+}
diff --git a/pkgs/tools/security/sherlock/default.nix b/pkgs/tools/security/sherlock/default.nix
deleted file mode 100644
index cdf40eacedae..000000000000
--- a/pkgs/tools/security/sherlock/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{ lib
-, fetchFromGitHub
-, makeWrapper
-, python3
-, unstableGitUpdater
-, poetry
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "sherlock";
-  version = "0-unstable-2024-06-09";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "sherlock-project";
-    repo = "sherlock";
-    rev = "d678908c00f16c7f6c44efc0357cef713fa96739";
-    hash = "sha256-XAXDqbdHQta9OiupbPmmyp3TK1VLtDQ7CadsOei/6rs=";
-  };
-
-  patches = [
-    # Avoid hardcoding sherlock
-    ./fix-sherlock-bin-test.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace tests/sherlock_interactives.py \
-      --replace @sherlockBin@ "$out/bin/sherlock"
-  '';
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    certifi
-    colorama
-    pandas
-    pysocks
-    requests
-    requests-futures
-    stem
-    torrequest
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share
-    cp -R ./sherlock $out/share
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    makeWrapper ${python3.interpreter} $out/bin/sherlock \
-      --add-flags "-m" \
-      --add-flags "sherlock" \
-      --prefix PYTHONPATH : "$PYTHONPATH:$out/share"
-  '';
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-    poetry
-    poetry-core
-    jsonschema
-    openpyxl
-    stem
-    pythonRelaxDepsHook
-  ];
-
-  pythonRelaxDeps = [
-    "stem"
-  ];
-
-  pytestFlagsArray = [
-    "-m"
-    "'not online'"
-  ];
-
-  passthru.updateScript = unstableGitUpdater {
-    hardcodeZeroVersion = true;
-  };
-
-  meta = with lib; {
-    homepage = "https://sherlock-project.github.io/";
-    description = "Hunt down social media accounts by username across social networks";
-    license = licenses.mit;
-    mainProgram = "sherlock";
-    maintainers = with maintainers; [ applePrincess ];
-  };
-}
diff --git a/pkgs/tools/security/sherlock/fix-sherlock-bin-test.patch b/pkgs/tools/security/sherlock/fix-sherlock-bin-test.patch
deleted file mode 100644
index 29bd66bc4d2c..000000000000
--- a/pkgs/tools/security/sherlock/fix-sherlock-bin-test.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-commit 34d1da31d87d90beae1dacd303ab166cecbd2baa
-Author: Lein Matsumaru <applePrincess@applePrincess.io>
-Date:   Tue May 21 12:22:12 2024 +0000
-
-    b
-
-diff --git a/tests/sherlock_interactives.py b/tests/sherlock_interactives.py
-index d0424af..59c7bd2 100644
---- a/tests/sherlock_interactives.py
-+++ b/tests/sherlock_interactives.py
-@@ -10,7 +10,7 @@ class Interactives:
-         if platform.system == "Windows":
-             command:str = f"py -m sherlock {args}"
-         else:
--            command:str = f"sherlock {args}"
-+            command:str = f"@sherlockBin@ {args}"
- 
-         proc_out:str = ""
-         try:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5bab9b00055c..aed684a1533b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30917,8 +30917,6 @@ with pkgs;
 
   gjay = callPackage ../applications/audio/gjay { };
 
-  sherlock = callPackage ../tools/security/sherlock { };
-
   stratovirt = callPackage ../applications/virtualization/stratovirt { };
 
   rhythmbox = callPackage ../applications/audio/rhythmbox { };
