From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] pythonPackages.indico-fonts: init at 1.2
Date: Wed, 03 Jan 2024 12:12:20 +0000
Message-ID: <278472.patch.acc2c17c845a@nixpkgs.nixlore.dev>
In-Reply-To: <278472@nixpkgs.nixlore.dev>
References: <278472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278472/commits/acc2c17c845a937492fee9e9ab49e64e80ba934f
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
index 7741cca8f0a2..39d56d0933b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5687,6 +5687,8 @@ self: super: with self; {
 
   indexed-zstd = callPackage ../development/python-modules/indexed-zstd { inherit (pkgs) zstd; };
 
+  indico-fonts = callPackage ../development/python-modules/indico-fonts { };
+
   infinity = callPackage ../development/python-modules/infinity { };
 
   inflect = callPackage ../development/python-modules/inflect { };
