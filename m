From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python312Packages.codecov: drop
Date: Thu, 24 Oct 2024 06:02:21 +0000
Message-ID: <350862.patch.2830c1b5a300@nixpkgs.nixlore.dev>
In-Reply-To: <350862@nixpkgs.nixlore.dev>
References: <350862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350862/commits/2830c1b5a3006b89787b462d0a25bd54107a7d14
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this library is deprecated(per upstream
https://github.com/codecov/codecov-python), so it is being removed.
---
 .../python-modules/codecov/default.nix        | 53 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/development/python-modules/codecov/default.nix

diff --git a/pkgs/development/python-modules/codecov/default.nix b/pkgs/development/python-modules/codecov/default.nix
deleted file mode 100644
index 8bac2ebf313c..000000000000
--- a/pkgs/development/python-modules/codecov/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  coverage,
-  ddt,
-  fetchFromGitHub,
-  mock,
-  pytestCheckHook,
-  requests,
-}:
-
-buildPythonPackage rec {
-  pname = "codecov";
-  version = "2.1.13";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "codecov";
-    repo = "codecov-python";
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-cZEpAw8uv/XGiGzdBZ9MnabNaTP0did2GT+BkKMJM/E=";
-  };
-
-  propagatedBuildInputs = [
-    requests
-    coverage
-  ];
-
-  nativeCheckInputs = [
-    ddt
-    mock
-    pytestCheckHook
-  ];
-
-  pytestFlagsArray = [ "tests/test.py" ];
-
-  disabledTests = [
-    # No git repo available and network
-    "test_bowerrc_none"
-    "test_prefix"
-    "test_send"
-  ];
-
-  pythonImportsCheck = [ "codecov" ];
-
-  meta = with lib; {
-    description = "Python report uploader for Codecov";
-    mainProgram = "codecov";
-    homepage = "https://codecov.io/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 316400d960b1..505af5eab26e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -114,6 +114,7 @@ mapAliases ({
   clvm-tools = throw "clvm-tools has been removed. see https://github.com/NixOS/nixpkgs/pull/270254"; # added 2023-11-26
   clvm-tools-rs = throw "clvm-tools-rs has been removed. see https://github.com/NixOS/nixpkgs/pull/270254"; # added 2023-11-26
   cntk = throw "cntk has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2023-10-09
+  codecov = throw "python-codecov has been removed, as it was broken and archived by upstream."; # Added 2024-10-24
   codespell = throw "codespell has been promoted to a top-level attribute name: `pkgs.codespell`"; # Added 2022-10-02
   ColanderAlchemy = colanderalchemy; # added 2023-02-19
   command_runner = command-runner; # added 2024-03-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aacd64efffab..bf228a08b5d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2434,8 +2434,6 @@ self: super: with self; {
 
   cocotb-bus = callPackage ../development/python-modules/cocotb-bus { };
 
-  codecov = callPackage ../development/python-modules/codecov { };
-
   codepy = callPackage ../development/python-modules/codepy { };
 
   cogapp = callPackage ../development/python-modules/cogapp { };
