From: "punsii" <punsii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Ultralytics (Python Library)
Date: Sat, 04 Jan 2025 15:39:44 +0000
Message-ID: <308154.c2571336497@nixpkgs.nixlore.dev>
In-Reply-To: <308154@nixpkgs.nixlore.dev>
References: <308154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308154#issuecomment-2571336497
X-GitHub-Login: punsii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a diff from a personal project where i use ultralytics/yolo. Its pretty straight forward and seems to works for me on unstable.
```
commit 0ea51b89bc47305dfdb365f6076a33db2f2c0f64
Author: Paul Menhart <->
Date:   Sat Jan 1 16:26:19 2025 +0100

    package ultralytics for nixos

diff --git a/nix/pkgs/default.nix b/nix/pkgs/default.nix
index fd4dc3b..7d10cbb 100644
--- a/nix/pkgs/default.nix
+++ b/nix/pkgs/default.nix
@@ -30,6 +30,8 @@ rec {
+  ultralytics = callPackage ./ultralytics { inherit ultralytics-thop; };
+  ultralytics-thop = callPackage ./ultralytics-thop { };
 }
diff --git a/nix/pkgs/ultralytics-thop/default.nix b/nix/pkgs/ultralytics-thop/default.nix
new file mode 100644
index 0000000..655fac4
--- /dev/null
+++ b/nix/pkgs/ultralytics-thop/default.nix
@@ -0,0 +1,18 @@
+{ python3, fetchPypi, ... }:
+python3.pkgs.buildPythonPackage rec {
+  pname = "ultralytics-thop";
+  version = "2.0.13";
+  src = fetchPypi {
+    inherit version;
+    pname = "ultralytics_thop";
+    hash = "sha256-r9cWGbYaodEYWNaf/ynBweQ4ocdrwnTg6qBAVIYnw4Q=";
+  };
+
+  pyproject = true;
+
+  propagatedBuildInputs = with python3.pkgs; [
+    setuptools
+    torch
+    numpy
+  ];
+}
diff --git a/nix/pkgs/ultralytics/default.nix b/nix/pkgs/ultralytics/default.nix
new file mode 100644
index 0000000..55180a1
--- /dev/null
+++ b/nix/pkgs/ultralytics/default.nix
@@ -0,0 +1,39 @@
+{
+  python3,
+  fetchPypi,
+  ultralytics-thop,
+  ...
+}:
+python3.pkgs.buildPythonPackage rec {
+  pname = "ultralytics";
+  version = "8.3.55";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-BN3OteJOfiLpfH33UJVp8retnWnAzo0xUgLAlmJjv4A=";
+  };
+
+  pyproject = true;
+
+  propagatedBuildInputs = with python3.pkgs; [
+    setuptools
+    matplotlib
+    numpy
+    opencv-python
+    pandas
+    pillow
+    psutil
+    py-cpuinfo
+    pyyaml
+    requests
+    scipy
+    seaborn
+    torch
+    torchvision
+    tqdm
+    ultralytics-thop
+  ];
+
+  preBuild = ''
+    sed -i '/torchvision>=0.9.0/d' pyproject.toml
+  '';
+}
```
Im not sure if removing the torchvision version lock actually breaks anything.
If everything works i will adapt it for nixpkgs and create a MR in the following weeks.
