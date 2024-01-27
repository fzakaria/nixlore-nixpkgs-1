From: "Edmund Miller" <git@edmundmiller.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python31{1,2}Packages.spectra: init at 0.0.11
Date: Sat, 27 Jan 2024 23:12:23 +0000
Message-ID: <284361.patch.f1791e44bb1f@nixpkgs.nixlore.dev>
In-Reply-To: <284361@nixpkgs.nixlore.dev>
References: <284361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284361/commits/f1791e44bb1f865a4977d2226e1beda6d170fac0
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spectra/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/spectra/default.nix

diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
new file mode 100644
index 000000000000..de148c28f932
--- /dev/null
+++ b/pkgs/development/python-modules/spectra/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  colormath,
+}:
+
+buildPythonPackage rec {
+  pname = "spectra";
+  version = "0.0.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jsvine";
+    repo = "spectra";
+    rev = "v${version}";
+    hash = "sha256-4A2TWTxYqckJ3DX5cd2KN3KXcmO/lQdXmOEnGi76RsA=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [ colormath ];
+
+  pythonImportsCheck = [ "spectra" ];
+
+  meta = {
+    description = "Easy color scales and color conversion for Python";
+    homepage = "https://github.com/jsvine/spectra";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ edmundmiller ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f22815913e25..d3a5a65c2e47 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14626,6 +14626,8 @@ self: super: with self; {
 
   speaklater3 = callPackage ../development/python-modules/speaklater3 { };
 
+  spectra = callPackage ../development/python-modules/spectra { };
+
   spectral-cube = callPackage ../development/python-modules/spectral-cube { };
 
   speechbrain = callPackage ../development/python-modules/speechbrain { };
