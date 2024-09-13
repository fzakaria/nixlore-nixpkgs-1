From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pandas-stubs: 2.2.2.240603 -> 2.2.2.240909
Date: Fri, 13 Sep 2024 07:18:03 +0000
Message-ID: <341512.patch.1e12eebe2e6a@nixpkgs.nixlore.dev>
In-Reply-To: <341512@nixpkgs.nixlore.dev>
References: <341512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341512/commits/1e12eebe2e6acbb82248f1b827f15496ce85002e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: pandas-dev/pandas-stubs@refs/tags/v2.2.2.240603...v2.2.2.240909
---
 .../python-modules/pandas-stubs/default.nix       | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
index 843ae520be02..62cefd16c3cd 100644
--- a/pkgs/development/python-modules/pandas-stubs/default.nix
+++ b/pkgs/development/python-modules/pandas-stubs/default.nix
@@ -24,6 +24,7 @@
   pandas,
   pyarrow,
   pyreadstat,
+  python-calamine,
   scipy,
   sqlalchemy,
   tables,
@@ -35,16 +36,16 @@
 
 buildPythonPackage rec {
   pname = "pandas-stubs";
-  version = "2.2.2.240603";
+  version = "2.2.2.240909";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "pandas-dev";
     repo = "pandas-stubs";
     rev = "refs/tags/v${version}";
-    hash = "sha256-wJ7lN1+BGNqhwgPLmmpb3foX6rIEy3R62rOvu0mr8xs=";
+    hash = "sha256-Dt2a4l5WAOizUeaDa80CRuvyPT9mWfFz+zGZMm3vQP4=";
   };
 
   build-system = [ poetry-core ];
@@ -73,9 +74,7 @@ buildPythonPackage rec {
     typing-extensions
     xarray
     xlsxwriter
-
-    # missing dependencies in nixpkgs
-    # python-calamine
+    python-calamine
   ];
 
   disabledTests =
@@ -83,10 +82,12 @@ buildPythonPackage rec {
       # Missing dependencies, error and warning checks
       "test_all_read_without_lxml_dtype_backend" # pyarrow.orc
       "test_orc" # pyarrow.orc
-      "test_read_excel" # python-calamine
       "test_plotting" # UserWarning: No artists with labels found to put in legend.
       "test_spss" # FutureWarning: ChainedAssignmentError: behaviour will change in pandas 3.0!
       "test_show_version"
+      # FutureWarning: In the future `np.bool` will be defined as the corresponding...
+      "test_timedelta_cmp"
+      "test_timestamp_cmp"
     ]
     ++ lib.optionals stdenv.isDarwin [
       "test_clipboard" # FileNotFoundError: [Errno 2] No such file or directory: 'pbcopy'
