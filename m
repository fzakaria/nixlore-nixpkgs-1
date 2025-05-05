From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] octodns-providers.hetzner: 0.0.2-unstable-2023-09-29 -> 1.0.0
Date: Mon, 05 May 2025 19:26:35 +0000
Message-ID: <404452.patch.2d1a3f4eaa8c@nixpkgs.nixlore.dev>
In-Reply-To: <404452@nixpkgs.nixlore.dev>
References: <404452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404452/commits/2d1a3f4eaa8caf7ce4cc85156c71a1b55953238b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/octodns/octodns-hetzner/compare/620840593a520dac9e365240b3ab361ded309c8e...v1.0.0

Changelog: https://github.com/octodns/octodns-hetzner/blob/v1.0.0/CHANGELOG.md
---
 .../oc/octodns/providers/hetzner/package.nix  | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/hetzner/package.nix b/pkgs/by-name/oc/octodns/providers/hetzner/package.nix
index 003af5b528f9..78378c21552e 100644
--- a/pkgs/by-name/oc/octodns/providers/hetzner/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/hetzner/package.nix
@@ -12,24 +12,23 @@
 
 buildPythonPackage rec {
   pname = "octodns-hetzner";
-  # the latest release tag is over a year behind.
-  version = "0.0.2-unstable-2023-09-29";
+  version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-hetzner";
-    rev = "620840593a520dac9e365240b3ab361ded309c8e";
-    hash = "sha256-WdYy8tc0+PYsKuyp3uqOzbxwhLSZ+06L3JVaTSATEKM=";
+    tag = "v${version}";
+    hash = "sha256-JYVztSO38y4F+p0glgtT9/QRdt9uDnOziMFXxBikzLg=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     octodns
     requests
   ];
@@ -41,11 +40,11 @@ buildPythonPackage rec {
     requests-mock
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Hetzner DNS provider for octoDNS";
     homepage = "https://github.com/octodns/octodns-hetzner/";
-    changelog = "https://github.com/octodns/octodns-hetzner/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = teams.octodns.members;
+    changelog = "https://github.com/octodns/octodns-hetzner/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.octodns ];
   };
 }
