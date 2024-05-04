From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] pythonPackages.indico-fonts: init at 1.2
Date: Sat, 04 May 2024 16:54:41 +0000
Message-ID: <309071.patch.331924e7eb5e@nixpkgs.nixlore.dev>
In-Reply-To: <309071@nixpkgs.nixlore.dev>
References: <309071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309071/commits/331924e7eb5e387d4a42bb95af595f438a0701aa
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/indico-fonts/default.nix   | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/indico-fonts/default.nix

diff --git a/pkgs/development/python-modules/indico-fonts/default.nix b/pkgs/development/python-modules/indico-fonts/default.nix
new file mode 100644
index 000000000000..4a481c526d38
--- /dev/null
+++ b/pkgs/development/python-modules/indico-fonts/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, python3
+, fetchPypi
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "indico-fonts";
+  version = "1.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-bwEh+VYRY2ZXjgR2s+KhZWwUexgMb3C8EXhok23KAD0=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  pythonImportsCheck = [ "indico_fonts" ];
+
+  meta = with lib; {
+    description = "Indico - Binary fonts";
+    homepage = "https://pypi.org/project/indico-fonts/";
+    license = with licenses; [ arphicpl ofl wadalab ];
+    maintainers = with maintainers; [ thubrecht ];
+    mainProgram = "indico-fonts";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81c0511f877b..b6bde776cdb8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5749,6 +5749,8 @@ self: super: with self; {
 
   indexed-zstd = callPackage ../development/python-modules/indexed-zstd { inherit (pkgs) zstd; };
 
+  indico-fonts = callPackage ../development/python-modules/indico-fonts { };
+
   infinity = callPackage ../development/python-modules/infinity { };
 
   inflect = callPackage ../development/python-modules/inflect { };
