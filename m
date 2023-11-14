From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.diffusers: init at 0.21.1
Date: Tue, 14 Nov 2023 10:14:10 +0000
Message-ID: <267417.patch.f465d5ad31b3@nixpkgs.nixlore.dev>
In-Reply-To: <267417@nixpkgs.nixlore.dev>
References: <267417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267417/commits/f465d5ad31b33b04d137c18fc5e06f7c35b2c2c5
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/diffusers/default.nix      | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/diffusers/default.nix

diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
new file mode 100644
index 000000000000..162538ce29ef
--- /dev/null
+++ b/pkgs/development/python-modules/diffusers/default.nix
@@ -0,0 +1,82 @@
+{ lib
+, accelerate
+, black
+, buildPythonPackage
+, datasets
+, fetchFromGitHub
+, filelock
+, flake8
+, huggingface-hub
+, importlib-metadata
+, isort
+, numpy
+, pillow
+, pytest
+, pytest-timeout
+, pytest-xdist
+, regex
+, requests
+, scipy
+, tensorboard
+, torch
+, transformers
+}:
+buildPythonPackage rec {
+  pname = "diffusers";
+  version = "0.21.1";
+  src = fetchFromGitHub {
+    owner = "huggingface";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-24Q5ReFVWx1uVECrD78gzbu5RUacfZVCGshO1rQG0Xs=";
+  };
+
+  propagatedBuildInputs = [
+    filelock
+    huggingface-hub
+    importlib-metadata
+    numpy
+    pillow
+    regex
+    requests
+    torch
+  ];
+
+  passthru.optional-dependencies = rec {
+    quality = [
+      black
+      isort
+      flake8
+    ];
+    training = [
+      accelerate
+      datasets
+      tensorboard
+    ];
+    test = [
+      datasets
+      pytest
+      pytest-timeout
+      pytest-xdist
+      scipy
+      transformers
+    ];
+    dev =
+      quality
+      ++ training
+      ++ test;
+  };
+  doCheck = false;
+
+  pythonImportsCheck = [ "diffusers" ];
+
+  meta = with lib; {
+    description = "Diffusion Model for image and audio generation";
+    homepage = "https://github.com/huggingface/diffusers";
+    changelog = "https://github.com/huggingface/diffusers/releases/tag/v${version}";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ elohmeier ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3be0b4503ed5..1563318d70d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2796,6 +2796,8 @@ self: super: with self; {
 
   diffsync = callPackage ../development/python-modules/diffsync { };
 
+  diffusers = callPackage ../development/python-modules/diffusers { };
+
   digital-ocean = callPackage ../development/python-modules/digitalocean { };
 
   digi-xbee = callPackage ../development/python-modules/digi-xbee { };
