From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] pywry: init at 0.6.2
Date: Thu, 14 Dec 2023 04:30:13 +0000
Message-ID: <274139.patch.64e449df4e92@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/64e449df4e92291549232fd3964a0291fea979b1
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywry/default.nix          | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywry/default.nix

diff --git a/pkgs/development/python-modules/pywry/default.nix b/pkgs/development/python-modules/pywry/default.nix
new file mode 100644
index 000000000000..c6b8905ec688
--- /dev/null
+++ b/pkgs/development/python-modules/pywry/default.nix
@@ -0,0 +1,53 @@
+{ lib, stdenv, buildPythonPackage, pythonOlder, fetchPypi, pytestCheckHook
+, pkg-config, rustPlatform, cargo, rustc, libiconv, Carbon, WebKit, setproctitle
+, webkitgtk, glib, AppKit }:
+
+buildPythonPackage rec {
+  pname = "pywry";
+  version = "0.6.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-m9iMNqsIYHKNnmQ2ABD4q87eQ2RWVgMOSmPmnoGpjJU=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-rC/PIoUWumJ+BvEfreAAM8QKDLLDJZSEgCs1mCTV2Uo=";
+  };
+
+  preBuild = ''
+    # Hardcode path to pywry binary as `find_pywry_bin` logic is not aware of how nix works
+    substituteInPlace python/pywry/backend.py \
+      --replace '"""Find the pywry binary."""' "return Path(\"$out/bin/pywry\")"
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    cargo
+    rustc
+  ];
+
+  buildInputs = lib.optionals stdenv.isLinux [ glib webkitgtk ]
+    ++ lib.optionals stdenv.isDarwin [ AppKit Carbon WebKit libiconv ];
+
+  propagatedBuildInputs = [ setproctitle ];
+
+  nativeCheckinputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pywry" ];
+
+  meta = with lib; {
+    changelog =
+      "https://github.com/OpenBB-finance/pywry/releases/tag/${version}";
+    description = "PyWry Web Viewer";
+    homepage = "https://github.com/OpenBB-finance/pywry";
+    license = licenses.mit;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 426de38c0db1..1670fb3d2716 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8434,6 +8434,10 @@ self: super: with self; {
 
   py-radix-sr = callPackage ../development/python-modules/py-radix-sr { };
 
+  pywry = callPackage ../development/python-modules/pywry {
+    inherit (pkgs.darwin.apple_sdk.frameworks) AppKit Carbon WebKit;
+  };
+
   nwdiag = callPackage ../development/python-modules/nwdiag { };
 
   oasatelematics = callPackage ../development/python-modules/oasatelematics { };
