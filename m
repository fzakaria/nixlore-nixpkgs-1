From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python27Packages.hypothesis: drop
Date: Tue, 24 Sep 2024 17:43:02 +0000
Message-ID: <344257.patch.4a6e089fa810@nixpkgs.nixlore.dev>
In-Reply-To: <344257@nixpkgs.nixlore.dev>
References: <344257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344257/commits/4a6e089fa810bb87dd13f8c60fd7a5156145e96e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/hypothesis/default.nix    | 45 -------------------
 pkgs/top-level/python2-packages.nix           |  2 -
 2 files changed, 47 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/hypothesis/default.nix

diff --git a/pkgs/development/python2-modules/hypothesis/default.nix b/pkgs/development/python2-modules/hypothesis/default.nix
deleted file mode 100644
index 06dd5930aae3..000000000000
--- a/pkgs/development/python2-modules/hypothesis/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib, buildPythonPackage, fetchFromGitHub
-, isPy3k, attrs, coverage, enum34, pexpect
-, doCheck ? true, pytest, pytest-xdist, flaky, mock
-, sortedcontainers
-}:
-buildPythonPackage rec {
-  # https://hypothesis.readthedocs.org/en/latest/packaging.html
-
-  # Hypothesis has optional dependencies on the following libraries
-  # pytz fake_factory django numpy pytest
-  # If you need these, you can just add them to your environment.
-
-  version = "4.57.1";
-  pname = "hypothesis";
-
-  # Use github tarballs that includes tests
-  src = fetchFromGitHub {
-    owner = "HypothesisWorks";
-    repo = "hypothesis-python";
-    rev = "hypothesis-python-${version}";
-    sha256 = "1qcpcrk6892hzyjsdr581pw6i4fj9035nv89mcjrcrzcmycdlfds";
-  };
-
-  postUnpack = "sourceRoot=$sourceRoot/hypothesis-python";
-
-  propagatedBuildInputs = [
-    attrs
-    coverage
-    sortedcontainers
-  ] ++ lib.optional (!isPy3k) enum34;
-
-  nativeCheckInputs = [ pytest pytest-xdist flaky mock pexpect ];
-  inherit doCheck;
-
-  checkPhase = ''
-    rm tox.ini # This file changes how py.test runs and breaks it
-    py.test tests/cover
-  '';
-
-  meta = with lib; {
-    description = "Python library for property based testing";
-    homepage = "https://github.com/HypothesisWorks/hypothesis";
-    license = licenses.mpl20;
-  };
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index c99ef9010243..7015fe5b067a 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -25,8 +25,6 @@ with self; with super; {
 
   futures = callPackage ../development/python2-modules/futures { };
 
-  hypothesis = callPackage ../development/python2-modules/hypothesis { };
-
   importlib-metadata = callPackage ../development/python2-modules/importlib-metadata { };
 
   jinja2 = callPackage ../development/python2-modules/jinja2 { };
