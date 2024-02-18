From: "Rodrigo Gryzinski" <contact@rogryza.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.confusable-homoglyphs: init at 3.3.1
Date: Sun, 18 Feb 2024 14:48:58 +0000
Message-ID: <289760.patch.58a161052bf6@nixpkgs.nixlore.dev>
In-Reply-To: <289760@nixpkgs.nixlore.dev>
References: <289760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289760/commits/58a161052bf67b549e6b41b4272cb9cb7df9eb38
X-GitHub-Login: RoGryza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../confusable_homoglyphs/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/confusable_homoglyphs/default.nix

diff --git a/pkgs/development/python-modules/confusable_homoglyphs/default.nix b/pkgs/development/python-modules/confusable_homoglyphs/default.nix
new file mode 100644
index 000000000000..42120d5feaff
--- /dev/null
+++ b/pkgs/development/python-modules/confusable_homoglyphs/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, click
+, fetchPypi
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "confusable_homoglyphs";
+  version = "3.3.1";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-uZUAHJsuG0zqDPXzhAp8eRiKjLutBT1pNXK9jBwexGA=";
+  };
+
+  nativeCheckInputs = [
+    click
+  ];
+
+  pythonImportsCheck = [
+    "confusable_homoglyphs"
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    ftp_proxy=http://invalid.org ${python.pythonOnBuildForHost.interpreter} -m unittest tests/*.py
+
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "A homoglyph is one of two or more graphemes, characters, or glyphs with shapes that appear identical or very similar.";
+    homepage = "https://sr.ht/~valhalla/confusable_homoglyphs/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rogryza ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b12de730281..3988bb95c673 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2402,6 +2402,8 @@ self: super: with self; {
 
   confluent-kafka = callPackage ../development/python-modules/confluent-kafka { };
 
+  confusable_homoglyphs = callPackage ../development/python-modules/confusable_homoglyphs { };
+
   confuse = callPackage ../development/python-modules/confuse { };
 
   confight = callPackage ../development/python-modules/confight { };
