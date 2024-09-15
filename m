From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] thonny: migrate to by-name
Date: Sun, 15 Sep 2024 07:01:11 +0000
Message-ID: <341989.patch.7d0b98b4b5f4@nixpkgs.nixlore.dev>
In-Reply-To: <341989@nixpkgs.nixlore.dev>
References: <341989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341989/commits/7d0b98b4b5f4568249ac6cbf50b11fcdc7830a21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/thonny/default.nix | 72 --------------------
 pkgs/by-name/th/thonny/package.nix           | 72 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 72 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/applications/editors/thonny/default.nix
 create mode 100644 pkgs/by-name/th/thonny/package.nix

diff --git a/pkgs/applications/editors/thonny/default.nix b/pkgs/applications/editors/thonny/default.nix
deleted file mode 100644
index 0ff468dcd38a..000000000000
--- a/pkgs/applications/editors/thonny/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, python3, makeDesktopItem, copyDesktopItems, desktopToDarwinBundle }:
-
-with python3.pkgs;
-
-buildPythonApplication rec {
-  pname = "thonny";
-  version = "4.1.6";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-/ms2RESnV3bsJpK1zYYLHNUu1FtA6PntaseTbKMfUMc=";
-  };
-
-  nativeBuildInputs = [ copyDesktopItems ]
-    ++ lib.optional stdenv.isDarwin desktopToDarwinBundle;
-
-  desktopItems = [ (makeDesktopItem {
-    name = "Thonny";
-    exec = "thonny";
-    icon = "thonny";
-    desktopName = "Thonny";
-    comment     = "Python IDE for beginners";
-    categories  = [ "Development" "IDE" ];
-  }) ];
-
-  propagatedBuildInputs = with python3.pkgs; ([
-    jedi
-    pyserial
-    tkinter
-    docutils
-    pylint
-    mypy
-    pyperclip
-    asttokens
-    send2trash
-  ] ++ lib.optionals stdenv.isLinux [
-    dbus-next
-  ]);
-
-  preInstall = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  preFixup = ''
-    wrapProgram "$out/bin/thonny" \
-       --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath ${python3.pkgs.jedi})
-  '';
-
-  postInstall = ''
-    install -Dm644 ./packaging/icons/thonny-48x48.png $out/share/icons/hicolor/48x48/apps/thonny.png
-  '';
-
-  # Tests need a DISPLAY
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Python IDE for beginners";
-    longDescription = ''
-      Thonny is a Python IDE for beginners. It supports different ways
-      of stepping through the code, step-by-step expression
-      evaluation, detailed visualization of the call stack and a mode
-      for explaining the concepts of references and heap.
-    '';
-    homepage = "https://www.thonny.org/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ leenaars ];
-    platforms = platforms.unix;
-    mainProgram = "thonny";
-  };
-}
diff --git a/pkgs/by-name/th/thonny/package.nix b/pkgs/by-name/th/thonny/package.nix
new file mode 100644
index 000000000000..0ff468dcd38a
--- /dev/null
+++ b/pkgs/by-name/th/thonny/package.nix
@@ -0,0 +1,72 @@
+{ lib, stdenv, fetchFromGitHub, python3, makeDesktopItem, copyDesktopItems, desktopToDarwinBundle }:
+
+with python3.pkgs;
+
+buildPythonApplication rec {
+  pname = "thonny";
+  version = "4.1.6";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/ms2RESnV3bsJpK1zYYLHNUu1FtA6PntaseTbKMfUMc=";
+  };
+
+  nativeBuildInputs = [ copyDesktopItems ]
+    ++ lib.optional stdenv.isDarwin desktopToDarwinBundle;
+
+  desktopItems = [ (makeDesktopItem {
+    name = "Thonny";
+    exec = "thonny";
+    icon = "thonny";
+    desktopName = "Thonny";
+    comment     = "Python IDE for beginners";
+    categories  = [ "Development" "IDE" ];
+  }) ];
+
+  propagatedBuildInputs = with python3.pkgs; ([
+    jedi
+    pyserial
+    tkinter
+    docutils
+    pylint
+    mypy
+    pyperclip
+    asttokens
+    send2trash
+  ] ++ lib.optionals stdenv.isLinux [
+    dbus-next
+  ]);
+
+  preInstall = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  preFixup = ''
+    wrapProgram "$out/bin/thonny" \
+       --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath ${python3.pkgs.jedi})
+  '';
+
+  postInstall = ''
+    install -Dm644 ./packaging/icons/thonny-48x48.png $out/share/icons/hicolor/48x48/apps/thonny.png
+  '';
+
+  # Tests need a DISPLAY
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python IDE for beginners";
+    longDescription = ''
+      Thonny is a Python IDE for beginners. It supports different ways
+      of stepping through the code, step-by-step expression
+      evaluation, detailed visualization of the call stack and a mode
+      for explaining the concepts of references and heap.
+    '';
+    homepage = "https://www.thonny.org/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ leenaars ];
+    platforms = platforms.unix;
+    mainProgram = "thonny";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 153f1675d545..c69fb86a1351 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33608,8 +33608,6 @@ with pkgs;
 
   thokr = callPackage ../applications/misc/thokr { };
 
-  thonny = callPackage ../applications/editors/thonny { };
-
   betterbird-unwrapped = callPackage ../applications/networking/mailreaders/betterbird { };
   betterbird = wrapThunderbird betterbird-unwrapped {
     desktopName = "Betterbird";
