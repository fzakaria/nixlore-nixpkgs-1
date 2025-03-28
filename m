From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.materialx: disable auto updates
Date: Fri, 28 Mar 2025 23:41:45 +0000
Message-ID: <394140.patch.df753aff1246@nixpkgs.nixlore.dev>
In-Reply-To: <394140@nixpkgs.nixlore.dev>
References: <394140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394140/commits/df753aff1246591b6574f2b8c69fd1a28e1ae0df
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See e.g. bb4281dcaa318e63b0315dd2122fd60522c682a9 and
27810f1018550870092a55707bf4e31598cd4d85 where we had to revert, and
https://github.com/NixOS/nixpkgs/pull/394139 where every dependent
package is failing.
---
 pkgs/development/python-modules/materialx/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/materialx/default.nix b/pkgs/development/python-modules/materialx/default.nix
index 5d2c09dfef7f..43b766a5662f 100644
--- a/pkgs/development/python-modules/materialx/default.nix
+++ b/pkgs/development/python-modules/materialx/default.nix
@@ -18,6 +18,9 @@ buildPythonPackage rec {
   pname = "materialx";
   version = "1.38.10";
 
+  # nixpkgs-update: no auto update
+  # Updates are disabled due to API breakage in 1.39+ that breaks almost all
+  # consumers.
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "MaterialX";
