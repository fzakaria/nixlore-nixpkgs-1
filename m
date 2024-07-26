From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.chart-studio: 5.23.0 -> 1.1.0-unstable-2024-07-23
Date: Fri, 26 Jul 2024 19:27:40 +0000
Message-ID: <330248.patch.55e56b8e841a@nixpkgs.nixlore.dev>
In-Reply-To: <330248@nixpkgs.nixlore.dev>
References: <330248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330248/commits/55e56b8e841a6451c4a560aa7560c468e87d76be
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chart-studio/default.nix          | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/chart-studio/default.nix b/pkgs/development/python-modules/chart-studio/default.nix
index e3affbee36d3..b850ed89301e 100644
--- a/pkgs/development/python-modules/chart-studio/default.nix
+++ b/pkgs/development/python-modules/chart-studio/default.nix
@@ -4,24 +4,23 @@
   fetchFromGitHub,
   mock,
   plotly,
-  pytest,
   requests,
   retrying,
   setuptools,
-  six,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "chart-studio";
-  version = "5.23.0";
+  version = "1.1.0-unstable-2024-07-23";
   pyproject = true;
 
   # chart-studio was split from plotly
   src = fetchFromGitHub {
     owner = "plotly";
     repo = "plotly.py";
-    rev = "refs/tags/v${version}";
+    # We use plotly's upstream version as it's the same repo, but chart studio has its own version number.
+    rev = "v5.23.0";
     hash = "sha256-K1hEs00AGBCe2fgytyPNWqE5M0jU5ESTzynP55kc05Y=";
   };
 
@@ -33,19 +32,18 @@ buildPythonPackage rec {
     plotly
     requests
     retrying
-    six
   ];
 
   nativeCheckInputs = [
     mock
     pytestCheckHook
-    pytest
   ];
+
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
 
-  # most tests talk to a network service, so only run ones that don't
+  # most tests talk to a network service, so only run ones that don't do that.
   pytestFlagsArray = [
     "chart_studio/tests/test_core"
     "chart_studio/tests/test_plot_ly/test_api"
