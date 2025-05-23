From: "noiioiu" <noiioiu@cocaine.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.cypari: init at 2.5.5
Date: Fri, 23 May 2025 00:13:21 +0000
Message-ID: <409968.patch.3d1cc9c9f028@nixpkgs.nixlore.dev>
In-Reply-To: <409968@nixpkgs.nixlore.dev>
References: <409968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409968/commits/3d1cc9c9f02885f09ba909e80c41f3196adf2a56
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cypari/default.nix         | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/cypari/default.nix

diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
new file mode 100644
index 000000000000..36dc96afd7e8
--- /dev/null
+++ b/pkgs/development/python-modules/cypari/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchurl,
+  setuptools,
+  cython,
+  bash,
+  perl,
+  gnum4,
+  texliveBasic,
+}:
+
+buildPythonPackage rec {
+  pname = "cypari";
+  version = "2.5.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "3-manifolds";
+    repo = "CyPari";
+    tag = "${version}_as_released";
+    hash = "sha256:0ikglb00ll3zyw46mipc6j53jh2j2avm41929hj667h3mga4x7s4";
+  };
+
+  pariVersion = "pari-2.15.4";
+  pariSrc = fetchurl {
+    url = "https://pari.math.u-bordeaux.fr/pub/pari/OLD/2.15/${pariVersion}.tar.gz";
+    hash = "sha256-w1Rb/uDG37QLd/tLurr5mdguYAabn20ovLbPAEyMXA8=";
+  };
+
+  gmpVersion = "gmp-6.3.0";
+  gmpSrc = fetchurl {
+    url = "https://ftp.gnu.org/gnu/gmp/${gmpVersion}.tar.bz2";
+    hash = "sha256-rCghGnz7YJuuLiyNYFjWbI/pZDT3QM9v4uR7AA0cIMs=";
+  };
+
+  NIX_LDFLAGS = "-lc";
+
+  postPatch = ''
+    substituteInPlace ./setup.py --replace "/bin/bash" "${bash}/bin/bash"
+    ln -s ${pariSrc} ${pariVersion}.tar.gz
+    ln -s ${gmpSrc} ${gmpVersion}.tar.bz2
+  '';
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [
+    cython
+    gnum4
+    perl
+    texliveBasic
+  ];
+
+  pythonImportsCheck = [ "cypari" ];
+
+  meta = with lib; {
+    description = "Sage's PARI extension, modified to stand alone.";
+    homepage = "https://github.com/3-manifolds/CyPari";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ noiioiu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 04ef991dfaea..79b1369823b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3110,6 +3110,8 @@ self: super: with self; {
 
   cynthion = callPackage ../development/python-modules/cynthion { };
 
+  cypari = callPackage ../development/python-modules/cypari { };
+
   cypari2 = callPackage ../development/python-modules/cypari2 { };
 
   cypherpunkpay = callPackage ../development/python-modules/cypherpunkpay { };
