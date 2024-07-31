From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-google-auth: drop
Date: Wed, 31 Jul 2024 19:16:56 +0000
Message-ID: <331352.patch.fd9e28993f0d@nixpkgs.nixlore.dev>
In-Reply-To: <331352@nixpkgs.nixlore.dev>
References: <331352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331352/commits/fd9e28993f0d8a6440215bc007f68ee550d354f2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/aws-google-auth/default.nix | 84 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 1 insertion(+), 86 deletions(-)
 delete mode 100644 pkgs/tools/admin/aws-google-auth/default.nix

diff --git a/pkgs/tools/admin/aws-google-auth/default.nix b/pkgs/tools/admin/aws-google-auth/default.nix
deleted file mode 100644
index abe36d683dc1..000000000000
--- a/pkgs/tools/admin/aws-google-auth/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{ lib
-, buildPythonApplication
-, fetchFromGitHub
-, beautifulsoup4
-, boto3
-, configparser
-, filelock
-, keyring
-, keyrings-alt
-, lxml
-, pillow
-, requests
-, six
-, tabulate
-, tzlocal
-, nose
-, mock
-, setuptools
-, aws-google-auth
-, testers
-, withU2F ? false, python-u2flib-host
-}:
-
-buildPythonApplication rec {
-  pname = "aws-google-auth";
-  version = "0.0.38";
-
-  pyproject = true;
-
-  # Pypi doesn't ship the tests, so we fetch directly from GitHub
-  # https://github.com/cevoaustralia/aws-google-auth/issues/120
-  src = fetchFromGitHub {
-    owner = "cevoaustralia";
-    repo = "aws-google-auth";
-    rev = "refs/tags/${version}";
-    sha256 = "sha256-/Xe4RDA9sBEsBBV1VP91VX0VfO8alK8L70m9WrB7qu4=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-  ];
-
-  propagatedBuildInputs = [
-    beautifulsoup4
-    boto3
-    configparser
-    filelock
-    keyring
-    keyrings-alt
-    lxml
-    pillow
-    requests
-    six
-    tabulate
-    tzlocal
-  ] ++ lib.optional withU2F python-u2flib-host;
-
-  nativeCheckInputs = [
-    mock
-    nose
-  ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
-  # with pyproject the tests aren't attempted
-  # without pyproject the tests try to access internet
-  doCheck = false;
-
-  pythonImportsCheck = [ "aws_google_auth" ];
-
-  passthru.tests.version = testers.testVersion {
-    package = aws-google-auth;
-  };
-
-  meta = with lib; {
-    description = "Acquire AWS STS (temporary) credentials via Google Apps SAML Single Sign On";
-    mainProgram = "aws-google-auth";
-    homepage = "https://github.com/cevoaustralia/aws-google-auth";
-    maintainers = [ ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c3cb522b5926..16ce79bd5dc0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -140,6 +140,7 @@ mapAliases ({
   avldrums-lv2 = x42-avldrums; # Added 2020-03-29
   awesome-4-0 = awesome; # Added 2022-05-05
   aws-env = throw "aws-env has been removed as the upstream project was unmaintained"; # Added 2024-06-11
+  aws-google-auth = throw "aws-google-auth has been removed as the upstream project was unmaintained"; # Added 2024-07-31
 
   ### B ###
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9bf7e2cbffb..989f10466292 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3290,8 +3290,6 @@ with pkgs;
 
   aws-lambda-rie = callPackage ../tools/admin/aws-lambda-runtime-interface-emulator { };
 
-  aws-google-auth = python3Packages.callPackage ../tools/admin/aws-google-auth { };
-
   aws-mfa = python3Packages.callPackage ../tools/admin/aws-mfa { };
 
   aws-nuke = callPackage ../tools/admin/aws-nuke { };
