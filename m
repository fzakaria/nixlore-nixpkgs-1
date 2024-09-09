From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gget: init at 0.28.6
Date: Mon, 09 Sep 2024 23:19:56 +0000
Message-ID: <340880.patch.23da063f6e34@nixpkgs.nixlore.dev>
In-Reply-To: <340880@nixpkgs.nixlore.dev>
References: <340880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340880/commits/23da063f6e3488f1fe2c82cc5217d64f5afb6558
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gget/default.nix           | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/gget/default.nix

diff --git a/pkgs/development/python-modules/gget/default.nix b/pkgs/development/python-modules/gget/default.nix
new file mode 100644
index 000000000000..c8761ac6bdf4
--- /dev/null
+++ b/pkgs/development/python-modules/gget/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  setuptools,
+  beautifulsoup4,
+  ipython,
+  ipywidgets,
+  lxml,
+  matplotlib,
+  mysql-connector,
+  numpy,
+  pandas,
+  protobuf,
+  requests,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "gget";
+  version = "0.28.6";
+
+  src = fetchFromGitHub {
+    owner = "pachterlab";
+    repo = "gget";
+    rev = "v${version}";
+    hash = "sha256-Y6rKrl+Ls4uyIH1RxOsCkfh21xx9s52XtIKgZnXk8wA=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "allow-using-newer-mysql-connector-versions.patch";
+      url = "https://github.com/pachterlab/gget/commit/49c24c592061764c18b38ef4205409191a548e12.patch";
+      hash = "sha256-m8RwiTJ6YMIfR2LzdBIeB6JO2iL7WX7kNowFPp2Rz38=";
+    })
+    (fetchpatch {
+      name = "fix-setup-warns-and-errs.patch";
+      url = "https://github.com/pachterlab/gget/compare/main...d559bb5c4cbb2864828861e0881900131717a6c0.patch";
+      hash = "sha256-Xz4vR9qyWtbyzyPnSB+RHIAIfXJtF9BugJy39AuRVTk=";
+    })
+  ];
+
+  pyproject = true;
+  build-system = [ setuptools ];
+  dependencies = [
+    beautifulsoup4
+    ipython
+    ipywidgets
+    lxml
+    matplotlib
+    mysql-connector
+    numpy
+    pandas
+    protobuf
+    requests
+    tqdm
+  ];
+
+  env.MPLCONFIGDIR = "/tmp/.config/matplotlib";
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1390548108c6..6e0d990136e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4991,6 +4991,8 @@ self: super: with self; {
 
   gfsubsets = callPackage ../development/python-modules/gfsubsets { };
 
+  gget = callPackage ../development/python-modules/gget { };
+
   gguf = callPackage ../development/python-modules/gguf { };
 
   ghapi = callPackage ../development/python-modules/ghapi { };
