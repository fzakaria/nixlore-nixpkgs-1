From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mock-ssh-server: refactor
Date: Sat, 02 Nov 2024 12:41:39 +0000
Message-ID: <353110.patch.6d8da5fe9d86@nixpkgs.nixlore.dev>
In-Reply-To: <353110@nixpkgs.nixlore.dev>
References: <353110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353110/commits/6d8da5fe9d86d050f4538a2ad0800b83ca8bfd7f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mock-ssh-server/default.nix           | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mock-ssh-server/default.nix b/pkgs/development/python-modules/mock-ssh-server/default.nix
index abf911588ba2..72fef03db247 100644
--- a/pkgs/development/python-modules/mock-ssh-server/default.nix
+++ b/pkgs/development/python-modules/mock-ssh-server/default.nix
@@ -4,23 +4,26 @@
   fetchFromGitHub,
   paramiko,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "mock-ssh-server";
   version = "0.9.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "carletes";
-    repo = pname;
+    repo = "mock-ssh-server";
     rev = "refs/tags/${version}";
     hash = "sha256-yJd+WDidW5ouofytAKTlSiZhIQg2cLs8BvEp15qwtjo=";
   };
 
-  propagatedBuildInputs = [ paramiko ];
+  build-system = [ setuptools ];
+
+  dependencies = [ paramiko ];
 
   # Tests are running into a timeout on Hydra, they work locally
   doCheck = false;
