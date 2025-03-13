From: "countingbeeps" <gamedungeon@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] recon-ng: init at 5.1.2
Date: Thu, 13 Mar 2025 03:20:26 +0000
Message-ID: <389421.patch.c498ec77f141@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/c498ec77f141f9706e4dee8a3b8b7f2e641f3821
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recon-ng/package.nix | 72 ++++++++++++++++++++++++++++
 pkgs/by-name/re/recon-ng/setup.py    | 25 ++++++++++
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/re/recon-ng/package.nix
 create mode 100644 pkgs/by-name/re/recon-ng/setup.py

diff --git a/pkgs/by-name/re/recon-ng/package.nix b/pkgs/by-name/re/recon-ng/package.nix
new file mode 100644
index 000000000000..03aed8ec2638
--- /dev/null
+++ b/pkgs/by-name/re/recon-ng/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  substituteAll,
+  fetchpatch,
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "recon-ng";
+  version = "5.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lanmaster53";
+    repo = "recon-ng";
+    tag = "v${version}";
+    hash = "sha256-W7pL4Rl86i881V53SAwECAMp2Qj/azPM3mdvxvt+gjc=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+  ];
+
+  dependencies = with python3.pkgs; [
+    pyyaml
+    dnspython
+    lxml
+    mechanize
+    requests
+    flask
+    flask-restful
+    flasgger
+    dicttoxml
+    xlsxwriter
+    unicodecsv
+    rq
+  ];
+
+  patches = [
+    # Support python 3.12
+    # https://github.com/lanmaster53/recon-ng/pull/218
+    # This is merged and can be removed when updating
+    (fetchpatch {
+      name = "fix_python12.patch";
+      url = "https://github.com/lanmaster53/recon-ng/commit/e31c30e5c314cbc5e57a13f9d3ddf29afafc4cb3.patch";
+      hash = "sha256-e8BTRkwb42mTTwivZ0sTxVw1hnYCUVInmy91jyVc/tw=";
+    })
+  ];
+
+  postPatch =
+    let
+      setup = substituteAll {
+        src = ./setup.py;
+        inherit pname version;
+      };
+    in
+    ''
+      ln -s ${setup} setup.py
+    '';
+
+  postInstall = ''
+    cp VERSION $out/${python3.sitePackages}/
+    cp -R recon/core/web/{definitions.yaml,static,templates} $out/${python3.sitePackages}/recon/core/web/
+  '';
+
+  meta = {
+    description = "Full-featured framework providing a powerful environment to conduct web-based reconnaissance";
+    license = lib.licenses.gpl3Only;
+    homepage = "https://github.com/lanmaster53/recon-ng/";
+    maintainers = with lib.maintainers; [ gamedungeon ];
+  };
+}
diff --git a/pkgs/by-name/re/recon-ng/setup.py b/pkgs/by-name/re/recon-ng/setup.py
new file mode 100644
index 000000000000..44db60ce43a6
--- /dev/null
+++ b/pkgs/by-name/re/recon-ng/setup.py
@@ -0,0 +1,25 @@
+from setuptools import setup
+
+setup(
+    name='@pname@',
+    version='@version@',
+    install_requires=[
+        "pyyaml",
+        "dnspython",
+        "lxml",
+        "mechanize",
+        "requests",
+        "flask",
+        "flask-restful",
+        "flasgger",
+        "dicttoxml",
+        "xlsxwriter",
+        "unicodecsv",
+        "rq"
+    ],
+    scripts=[
+        'recon-ng',
+        "recon-cli",
+        "recon-web"
+    ],
+)
