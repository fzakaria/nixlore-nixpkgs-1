From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] klocalizer: init at 4.5.1
Date: Fri, 05 Jan 2024 17:42:54 +0000
Message-ID: <278970.patch.5fe27e7792d2@nixpkgs.nixlore.dev>
In-Reply-To: <278970@nixpkgs.nixlore.dev>
References: <278970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278970/commits/5fe27e7792d2a2c2bf4c7a676e53ef691650fc81
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klocalizer/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/kl/klocalizer/package.nix

diff --git a/pkgs/by-name/kl/klocalizer/package.nix b/pkgs/by-name/kl/klocalizer/package.nix
new file mode 100644
index 000000000000..893318740d64
--- /dev/null
+++ b/pkgs/by-name/kl/klocalizer/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3Packages
+}:
+
+let
+  version = "4.5.1";
+in
+python3Packages.buildPythonPackage {
+  pname = "klocalizer";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "paulgazz";
+    repo = "kmax";
+    inherit version;
+    rev = "v${version}";
+    hash = "sha256-fNs/i8kjc3P6XvX5lvSvNLfhoetr0plNVG+KcRD/Otc=";
+  };
+
+  # complains cryptically about wanting `--use-pep517`
+  doCheck = false;
+
+  propagatedBuildInputs = with python3Packages; [
+    packaging
+    z3
+    setuptools
+    regex
+    whatthepatch
+    requests
+  ];
+
+  meta = {
+    description = "Linux Kconfig constraint SAT/SMT solver";
+    license = [ lib.licenses.gpl2 ];
+    mainProgram = "klocalizer";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    homepage = "https://github.com/paulgazz/kmax";
+  };
+}
