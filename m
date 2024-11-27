From: "hakan-demirli" <ehdemirli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.noisereduce: init at 3.0.2
Date: Wed, 27 Nov 2024 05:45:52 +0000
Message-ID: <359500.patch.df963f8a07eb@nixpkgs.nixlore.dev>
In-Reply-To: <359500@nixpkgs.nixlore.dev>
References: <359500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359500/commits/df963f8a07eb5d95e3dfb4a5e95fc9a09d246a79
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/noisereduce/default.nix    | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/noisereduce/default.nix

diff --git a/pkgs/development/python-modules/noisereduce/default.nix b/pkgs/development/python-modules/noisereduce/default.nix
new file mode 100644
index 000000000000..e982ccfacfb5
--- /dev/null
+++ b/pkgs/development/python-modules/noisereduce/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  matplotlib,
+  numpy,
+  scipy,
+  librosa,
+  tqdm,
+  torch,
+}:
+buildPythonPackage rec {
+  pname = "noisereduce";
+  version = "3.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "timsainb";
+    repo = "noisereduce";
+    rev = "v${version}";
+    hash = "sha256-+49vVD242hjOr05z8FNvwHhcUJHWglqKrEkwDX7OMXU=";
+  };
+
+  postPatch = ''
+    # fix import check
+    # fix: cannot cache function 'x': no locator available
+    export NUMBA_CACHE_DIR=$TMP
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    scipy
+    librosa
+    tqdm
+    matplotlib
+  ];
+
+  optional-dependencies = {
+    PyTorch = [ torch ];
+  };
+
+  pythonImportsCheck = [ "noisereduce" ];
+
+  meta = {
+    description = "Noise reduction in python using spectral gating";
+    homepage = "https://github.com/timsainb/noisereduce";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hakan-demirli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28523b3886c2..9723dba79740 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9196,6 +9196,8 @@ self: super: with self; {
 
   noise = callPackage ../development/python-modules/noise { };
 
+  noisereduce = callPackage ../development/python-modules/noisereduce { };
+
   noiseprotocol = callPackage ../development/python-modules/noiseprotocol { };
 
   norfair = callPackage ../development/python-modules/norfair { };
