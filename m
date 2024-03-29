From: "Yuchen He" <yuchenhe126@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.gffutils: init at 0.12.0
Date: Fri, 29 Mar 2024 09:59:40 +0000
Message-ID: <299954.patch.fb8be24916f0@nixpkgs.nixlore.dev>
In-Reply-To: <299954@nixpkgs.nixlore.dev>
References: <299954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299954/commits/fb8be24916f0771b03e2783309c524a019670ec2
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yuchen He <yuchenhe126@gmail.com>
---
 .../python-modules/gffutils/default.nix       | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/gffutils/default.nix

diff --git a/pkgs/development/python-modules/gffutils/default.nix b/pkgs/development/python-modules/gffutils/default.nix
new file mode 100644
index 000000000000..1f685e0bc8f5
--- /dev/null
+++ b/pkgs/development/python-modules/gffutils/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  fetchurl,
+  pkgs,
+}:
+
+with python3.pkgs;
+
+  buildPythonApplication rec {
+    pname = "gffutils";
+    version = "0.12.0";
+    #pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "daler";
+      repo = "gffutils";
+      rev = "v${version}";
+      hash = "sha256-IU4KIkejU2p0DBpznk6kQR5lYqWYNjle40e4XKu+H0g=";
+    };
+
+    testsrc1 = fetchurl {
+      url = "https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_mouse/release_M28/gencode.vM28.annotation.gtf.gz";
+      sha256 = "sha256-rDoey8nG5OszLMN/qYM40V4TGFQmzrnJjRHl9ODkNB8=";
+    };
+
+    testsrc2 = fetchurl {
+      url = "ftp://ftp.ensembl.org/pub/release-83/gff3/saccharomyces_cerevisiae/Saccharomyces_cerevisiae.R64-1-1.83.gff3.gz";
+      sha256 = "sha256-skEtp4G7aFwXrHXWOfb1Gl2fhVgpTwJE7B8ETlRlfPg=";
+    };
+
+    nativeBuildInputs = [
+      setuptools
+      wheel
+    ];
+
+    propagatedBuildInputs = [
+      argcomplete
+      argh
+      pyfaidx
+      simplejson
+      six
+    ];
+
+    nativeCheckInputs = [
+      pytest
+      pkgs.gzip
+    ];
+
+    checkPhase = ''
+      cp ${testsrc1} gffutils/test/data/gencode.vM28.annotation.gtf.gz
+      cp ${testsrc2} gffutils/test/data/Saccharomyces_cerevisiae.R64-1-1.83.gff3.gz
+      gzip -d gffutils/test/data/Saccharomyces_cerevisiae.R64-1-1.83.gff3.gz
+    '';
+
+    pythonImportsCheck = ["gffutils"];
+
+    meta = with lib; {
+      description = "GFF and GTF file manipulation and interconversion";
+      homepage = "https://github.com/daler/gffutils";
+      license = licenses.mit;
+      maintainers = with maintainers; [lilacious];
+      mainProgram = "gffutils";
+    };
+  }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b030a14a79b4..4eef52481862 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4689,6 +4689,8 @@ self: super: with self; {
 
   gevent-websocket = callPackage ../development/python-modules/gevent-websocket { };
 
+  gffutils = callPackage ../development/python-modules/gffutils { };
+
   gflags = callPackage ../development/python-modules/gflags { };
 
   gflanguages = callPackage ../development/python-modules/gflanguages { };
