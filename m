From: "0xm00n" <rai0x00@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.noisereduce: init at 3.0.2
Date: Mon, 08 Apr 2024 07:15:44 +0000
Message-ID: <302511.patch.8875f3ac2c59@nixpkgs.nixlore.dev>
In-Reply-To: <302511@nixpkgs.nixlore.dev>
References: <302511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302511/commits/8875f3ac2c593bf8a111055d7f53393f1ac3cddb
X-GitHub-Login: 0xm00n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

squash

Update maintainers field in noisereduce package

maintainer name bs

Update maintainer-list.nix

maintainer added

syntax

trailing whitespace??
---
 maintainers/maintainer-list.nix               |  5 +++
 .../python-modules/noisereduce/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/noisereduce/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ff48ec64b1ed..3cc14c0b6430 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13596,6 +13596,11 @@
     githubId = 3579600;
     name = "Jacob Moody";
   };
+  moon = {
+    email = "compiler@tuta.io";
+    github = "0xm00n"; 
+    name = "moon";
+  };
   moosingin3space = {
     email = "moosingin3space@gmail.com";
     github = "moosingin3space";
diff --git a/pkgs/development/python-modules/noisereduce/default.nix b/pkgs/development/python-modules/noisereduce/default.nix
new file mode 100644
index 000000000000..a455a9e97ff8
--- /dev/null
+++ b/pkgs/development/python-modules/noisereduce/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, numpy
+, scipy
+, librosa
+, tqdm
+}:
+
+buildPythonPackage rec {
+  pname = "noisereduce";
+  version = "3.0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0a532d2223986e8295ae57a8f86fb4699a477636841237ffa8c323c959bd9c0b";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    scipy
+    librosa
+    tqdm
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Noise reduction in python using spectral gating";
+    homepage = "https://github.com/timsainb/noisereduce";
+    license = licenses.mit;
+    maintainers = with maintainers; [ moon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a78d1c956a7a..66f7a6b4ea0b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8810,6 +8810,8 @@ self: super: with self; {
 
   noiseprotocol = callPackage ../development/python-modules/noiseprotocol { };
 
+  noisereduce = callPackage ../development/python-modules/noisereduce { };
+
   norfair = callPackage ../development/python-modules/norfair { };
 
   normality = callPackage ../development/python-modules/normality { };
