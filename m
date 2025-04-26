From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] black-macchiato: Fix failing tests
Date: Sat, 26 Apr 2025 12:20:12 +0000
Message-ID: <402010.patch.67b99bb8830f@nixpkgs.nixlore.dev>
In-Reply-To: <402010@nixpkgs.nixlore.dev>
References: <402010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402010/commits/67b99bb8830fcbc30a6a5eecbe135ae0f07fe68b
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/black-macchiato/default.nix           | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/black-macchiato/default.nix b/pkgs/development/python-modules/black-macchiato/default.nix
index da26ce0ed3a8..56677dd344af 100644
--- a/pkgs/development/python-modules/black-macchiato/default.nix
+++ b/pkgs/development/python-modules/black-macchiato/default.nix
@@ -5,6 +5,7 @@
   pythonOlder,
   pytestCheckHook,
   black,
+  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -21,6 +22,14 @@ buildPythonPackage rec {
     sha256 = "0lc9w50nlbmlzj44krk7kxcia202fhybbnwfh77xixlc7vb4rayl";
   };
 
+  patches = [
+    # fix empty multi-line string test
+    (fetchpatch {
+      url = "https://github.com/wbolster/black-macchiato/commit/d3243a1c95b5029b3ffa12417f0c587a2ba79bcd.patch";
+      hash = "sha256-3m8U6c+1UCRy/Fkq6lk9LhwrFyE+q3GD2jnMA7N4ZJs=";
+    })
+  ];
+
   propagatedBuildInputs = [ black ];
 
   nativeCheckInputs = [
