From: "xyven1" <git@xyven.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.install-freedesktop: init at 0.1.2
Date: Sun, 12 May 2024 01:23:45 +0000
Message-ID: <310975.patch.fbffeb8e3424@nixpkgs.nixlore.dev>
In-Reply-To: <310975@nixpkgs.nixlore.dev>
References: <310975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310975/commits/fbffeb8e3424fc9298412015ba3dd9dd981dc550
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../install-freedesktop/default.nix           | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/install-freedesktop/default.nix

diff --git a/pkgs/development/python-modules/install-freedesktop/default.nix b/pkgs/development/python-modules/install-freedesktop/default.nix
new file mode 100644
index 000000000000..825fe21ff765
--- /dev/null
+++ b/pkgs/development/python-modules/install-freedesktop/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools-scm,
+}:
+buildPythonPackage rec {
+  pname = "install_freedesktop";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-PlqbNAQXW2nDE7ayjGuiHsgKK0q9lkr4ak3kPDChlfA=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Setuptools extension to install freedesktop.org app icons";
+    homepage = "https://github.com/welshjf/install_freedesktop";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ xyven1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b9b558c8353..4e50e9c3ed91 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6908,6 +6908,8 @@ self: super: with self; {
 
   insightface = callPackage ../development/python-modules/insightface { };
 
+  install-freedesktop = callPackage ../development/python-modules/install-freedesktop { };
+
   installer = callPackage ../development/python-modules/installer { };
 
   insteon-frontend-home-assistant =
