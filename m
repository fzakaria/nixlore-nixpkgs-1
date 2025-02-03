From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tclPackages.tcl-opencl: init at 0.8
Date: Mon, 03 Feb 2025 21:54:38 +0000
Message-ID: <379191.patch.a89ed9e7ebe3@nixpkgs.nixlore.dev>
In-Reply-To: <379191@nixpkgs.nixlore.dev>
References: <379191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379191/commits/a89ed9e7ebe33912c863a0dbc42d80eae79f88c1
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/tc/tcl-opencl/package.nix         | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/tc/tcl-opencl/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/tc/tcl-opencl/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcl-opencl/package.nix
new file mode 100644
index 000000000000..8113529518f7
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tc/tcl-opencl/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchFromGitHub,
+  opencl-headers,
+  ocl-icd,
+  vectcl,
+}:
+
+mkTclDerivation rec {
+  pname = "tcl-opencl";
+  version = "0.8";
+
+  src = fetchFromGitHub {
+    owner = "ray2501";
+    repo = "tcl-opencl";
+    tag = version;
+    hash = "sha256-nVqHWP6YbWbOAJsz0+4xYkOW3zWVmwhOI421Ak+8E3Q=";
+  };
+
+  buildInputs = [
+    ocl-icd
+    opencl-headers
+  ];
+
+  propagatedBuildInputs = [
+    vectcl
+  ];
+
+  configureFlags = [
+    "--with-vectcl=${vectcl}/lib/vectcl${vectcl.version}"
+  ];
+
+  meta = {
+    homepage = "https://github.com/ray2501/tcl-opencl";
+    description = "Tcl extension for OpenCL";
+    maintainers = with lib.maintainers; [ fgaz ];
+    license = lib.licenses.mit;
+  };
+}
