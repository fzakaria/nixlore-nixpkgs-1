From: "Nicodemus Paradiso" <hi@nicodemus.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Move to by-name as requested
Date: Wed, 21 May 2025 21:58:34 +0000
Message-ID: <409562.patch.a200961dd6b4@nixpkgs.nixlore.dev>
In-Reply-To: <409562@nixpkgs.nixlore.dev>
References: <409562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409562/commits/a200961dd6b4aa4c66aaa5b5e84989a1dc22ef32
X-GitHub-Login: nicodemus26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niimprint/package.nix | 46 +++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ni/niimprint/package.nix

diff --git a/pkgs/by-name/ni/niimprint/package.nix b/pkgs/by-name/ni/niimprint/package.nix
new file mode 100644
index 000000000000..225831097a7f
--- /dev/null
+++ b/pkgs/by-name/ni/niimprint/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "niimprint";
+  version = "0.1.0"; # Keep in sync with pyproject.toml
+
+  src = fetchFromGitHub {
+    owner = "AndBondStyle";
+    repo = "niimprint";
+    rev = "be39f68c16a5a7dc1b09bb173700d0ee1ec9cb66"; # Or a specific commit hash
+    sha256 = "sha256-+YISYchdqeVKrQ0h2cj5Jy2ezMjnQcWCCYm5f95H9dI="; # Needs to be updated
+  };
+
+  format = "pyproject";
+
+  nativeBuildInputs = with python3.pkgs; [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pillow
+    pyserial
+    click
+  ];
+  
+  # Disable tests as the package doesn't have any
+  doCheck = false;
+
+  postInstall = ''
+    mkdir -p $out/bin
+    makeWrapper ${python3.interpreter} $out/bin/niimprint \
+      --prefix PYTHONPATH : ${python3.pkgs.makePythonPath propagatedBuildInputs}:$out/${python3.sitePackages} \
+      --add-flags "-m niimprint"
+  '';
+
+  meta = with lib; {
+    description = "A command line tool to print to Niimbot label printers";
+    homepage = "https://github.com/AndBondStyle/niimprint";
+    license = licenses.mit; # Repository appears to use MIT license
+    maintainers = with maintainers; [ ];
+    platforms = platforms.all;
+  };
+}
