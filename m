From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.opencensus-ext-azure: refactor
Date: Thu, 16 Jan 2025 05:53:14 +0000
Message-ID: <374231.patch.7e2c03bbdf0a@nixpkgs.nixlore.dev>
In-Reply-To: <374231@nixpkgs.nixlore.dev>
References: <374231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374231/commits/7e2c03bbdf0ae994566e54ec9c8090b064dbdf82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opencensus-ext-azure/default.nix        | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opencensus-ext-azure/default.nix b/pkgs/development/python-modules/opencensus-ext-azure/default.nix
index bb6f73b8b28f..34db90917e06 100644
--- a/pkgs/development/python-modules/opencensus-ext-azure/default.nix
+++ b/pkgs/development/python-modules/opencensus-ext-azure/default.nix
@@ -7,19 +7,22 @@
   opencensus,
   psutil,
   requests,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "opencensus-ext-azure";
   version = "1.1.14";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-ycbrrVQq62GBMyLmJ9WImlY+e4xOAkv1hGnQbbc6sUg=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     azure-core
     azure-identity
     opencensus
