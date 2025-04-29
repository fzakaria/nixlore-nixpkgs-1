From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octodns-providers.bind: 0.0.6 -> 0.0.7
Date: Tue, 29 Apr 2025 19:38:36 +0000
Message-ID: <402887.patch.8fcae5ece56d@nixpkgs.nixlore.dev>
In-Reply-To: <402887@nixpkgs.nixlore.dev>
References: <402887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402887/commits/8fcae5ece56da0d5de90eb2d2d9aecc69d1e4640
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/octodns/octodns-bind/compare/v0.0.6...v0.0.7
---
 .../networking/octodns/providers/bind/package.nix  | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/octodns/providers/bind/package.nix b/pkgs/tools/networking/octodns/providers/bind/package.nix
index f61d1e276b8c..6f79bbc48a75 100644
--- a/pkgs/tools/networking/octodns/providers/bind/package.nix
+++ b/pkgs/tools/networking/octodns/providers/bind/package.nix
@@ -11,16 +11,16 @@
 
 buildPythonPackage rec {
   pname = "octodns-bind";
-  version = "0.0.6";
+  version = "0.0.7";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-bind";
     rev = "v${version}";
-    hash = "sha256-IxZr7Wds8wLfJg6rqCtJ59Sg/mCIJ1g9jDJ8CTM7O8w=";
+    hash = "sha256-cJbmGh0YNIu9fYH4It5SZG39ZsFoiOBERQXRd7kz8FY=";
   };
 
   nativeBuildInputs = [
@@ -40,11 +40,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  meta = with lib; {
-    description = " RFC compliant (Bind9) provider for octoDNS";
+  meta = {
+    description = "RFC compliant (Bind9) provider for octoDNS";
     homepage = "https://github.com/octodns/octodns-bind";
     changelog = "https://github.com/octodns/octodns-bind/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = teams.octodns.members;
+    license = lib.licenses.mit;
+    maintainers = lib.teams.octodns.members;
   };
 }
