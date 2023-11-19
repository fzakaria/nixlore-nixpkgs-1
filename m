From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zapzap: init at 4.5.5.2
Date: Sun, 19 Nov 2023 18:46:17 +0000
Message-ID: <268550.patch.519b76f6c2b6@nixpkgs.nixlore.dev>
In-Reply-To: <268550@nixpkgs.nixlore.dev>
References: <268550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268550/commits/519b76f6c2b6cecf6c32a9bdd0deda92b0c9d508
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapzap/default.nix | 51 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/za/zapzap/default.nix

diff --git a/pkgs/by-name/za/zapzap/default.nix b/pkgs/by-name/za/zapzap/default.nix
new file mode 100644
index 000000000000..06faf371bdcb
--- /dev/null
+++ b/pkgs/by-name/za/zapzap/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, fetchFromGitHub
+, buildPythonApplication
+, setuptools
+, pyqt6
+, pyqt6-webengine
+, dbus-python
+}:
+
+buildPythonApplication rec {
+  pname = "zapzap";
+  version = "4.5.5.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "zapzap-linux";
+    repo = "zapzap";
+    rev = version;
+    hash = "sha256-8IeFGTI+5kbeFGqH5DpHCY8pqzGhE48hPCEIKIe7jAM=";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    dbus-python
+    pyqt6
+    pyqt6-webengine
+  ];
+
+  # set a location to HOME to prevent error where the app tries to write in /homeless-shelter where he don't have the right
+  prePatch = "export HOME=$NIX_BUILD_TOP";
+
+  installPhase = ''
+    python setup.py install --prefix=$out
+    mkdir -p $out/usr/share/applications
+    cp -R share/applications/com.rtosta.zapzap.desktop $out/usr/share/applications/com.rtosta.zapzap.desktop
+    mkdir -p $out/usr/share/icons/hicolor/scalable/apps/
+    cp -R share/icons/com.rtosta.zapzap.svg $out/usr/share/icons/hicolor/scalable/apps/com.rtosta.zapzap.svg
+  '';
+
+  meta = with lib; {
+    description = "WhatsApp desktop application for Linux ";
+    homepage = "https://zapzap-linux.github.io/";
+    mainProgram = "zapzap";
+    license = licenses.gpl3Only;
+    changelog = "https://github.com/zapzap-linux/zapzap/releases/tag/${version}";
+    platforms = platforms.unix;
+    maintainers = [ maintainers.eymeric ];
+  };
+}
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 251e745f800c..d16a8cd24f2f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20345,6 +20345,8 @@ with pkgs;
 
   whatsapp-for-linux = callPackage ../applications/networking/instant-messengers/whatsapp-for-linux { };
 
+  zapzap = python3Packages.callPackage ../by-name/za/zapzap { };
+
   whatstyle = callPackage ../development/tools/misc/whatstyle {
     inherit (llvmPackages) clang-unwrapped;
   };
