From: "Roman Melnikov" <roman.melnikov@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Add copr-cli and dput to nixpkgs
Date: Tue, 12 Dec 2023 08:47:34 +0000
Message-ID: <273738.patch.bc9197946f30@nixpkgs.nixlore.dev>
In-Reply-To: <273738@nixpkgs.nixlore.dev>
References: <273738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273738/commits/bc9197946f30ffe4265f7e3c7825f8bf70f7416e
X-GitHub-Login: Sereja313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tools are needed for publishing Fedora and Ubuntu packages to Copr
and Launchpad.
---
 .../package-management/copr-cli/default.nix   | 25 +++++++++++++++++++
 .../tools/package-management/dput/default.nix | 16 ++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 3 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/package-management/copr-cli/default.nix
 create mode 100644 pkgs/tools/package-management/dput/default.nix

diff --git a/pkgs/tools/package-management/copr-cli/default.nix b/pkgs/tools/package-management/copr-cli/default.nix
new file mode 100644
index 000000000000..00d2fc837879
--- /dev/null
+++ b/pkgs/tools/package-management/copr-cli/default.nix
@@ -0,0 +1,25 @@
+{ fetchFromGitHub, python39Packages }:
+
+let
+  inherit (python39Packages) buildPythonApplication;
+  common-src = fetchFromGitHub {
+    owner = "fedora-copr";
+    repo = "copr";
+    rev = "copr-cli-1.95-1";
+    sha256 = "1qhn1l4ikkf6z391q1n68m9c50h1wvxya4w25pnzryklqz9xfra4";
+  };
+  python-copr = buildPythonApplication {
+    propagatedBuildInputs = with python39Packages;
+      [ requests-toolbelt requests marshmallow six munch ];
+    src = "${common-src}/python";
+    name = "copr";
+    version = "1.112";
+  };
+in buildPythonApplication rec {
+  propagatedBuildInputs = with python39Packages;
+    [ requests humanize jinja2 simplejson python-copr ];
+  src = "${common-src}/cli";
+  name = "copr-cli";
+  version = "1.95-1";
+  doCheck = false;
+}
diff --git a/pkgs/tools/package-management/dput/default.nix b/pkgs/tools/package-management/dput/default.nix
new file mode 100644
index 000000000000..3eabc4b555d9
--- /dev/null
+++ b/pkgs/tools/package-management/dput/default.nix
@@ -0,0 +1,16 @@
+{ fetchzip, python39Packages }:
+
+let
+  inherit (python39Packages) buildPythonApplication;
+in
+buildPythonApplication rec {
+  propagatedBuildInputs = with python39Packages;
+    [ debian gpgme pygpgme testscenarios pkgs.gpgme setuptools ];
+  src = fetchzip {
+    url = "https://launchpad.net/ubuntu/+archive/primary/+sourcefiles/dput/1.1.0ubuntu1/dput_1.1.0ubuntu1.tar.xz";
+    sha256 = "1dgmyhmpnw71y1qs9z6npi9m46qh2vjs5g2vvaj1ak57333w2f7d";
+  };
+  name = "dput";
+  version = "1.1.0";
+  doCheck = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 545175af47f0..91bcc8202c43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3665,6 +3665,8 @@ with pkgs;
 
   coolreader = libsForQt5.callPackage ../applications/misc/coolreader { };
 
+  copr-cli = callPackage ../tools/package-management/copr-cli {};
+
   corsair = with python3Packages; toPythonApplication corsair-scan;
 
   cosign = callPackage ../tools/security/cosign {
@@ -3759,6 +3761,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
+  dput = callPackage ../tools/package-management/dput {};
+
   droidcam = callPackage ../applications/video/droidcam { };
 
   droidmote = callPackage ../tools/inputmethods/droidmote { };
