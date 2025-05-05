From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] octodns-providers.powerdns: 0.0.7 -> 1.0.0
Date: Mon, 05 May 2025 19:26:36 +0000
Message-ID: <404452.patch.a0f8b823772b@nixpkgs.nixlore.dev>
In-Reply-To: <404452@nixpkgs.nixlore.dev>
References: <404452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404452/commits/a0f8b823772b8117d23da92074c4f3e105997d96
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/octodns/octodns-powerdns/compare/refs/tags/v0.0.7...refs/tags/v1.0.0

Changelog: https://github.com/octodns/octodns-powerdns/blob/refs/tags/v1.0.0/CHANGELOG.md
---
 .../oc/octodns/providers/powerdns/package.nix      | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/powerdns/package.nix b/pkgs/by-name/oc/octodns/providers/powerdns/package.nix
index aeb8c6abe8db..2505794e6bba 100644
--- a/pkgs/by-name/oc/octodns/providers/powerdns/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/powerdns/package.nix
@@ -12,16 +12,16 @@
 
 buildPythonPackage rec {
   pname = "octodns-powerdns";
-  version = "0.0.7";
+  version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-powerdns";
     tag = "v${version}";
-    hash = "sha256-wa/SHyTfj+iHnTq8t+3yzyGn+YULOdI88Aii16qPwPM=";
+    hash = "sha256-bdCX1oHFZRYr9PvLVbag/La087DMSXZfZ2W0mXffcUY=";
   };
 
   build-system = [
@@ -42,11 +42,11 @@ buildPythonPackage rec {
     requests-mock
   ];
 
-  meta = with lib; {
+  meta = {
     description = "PowerDNS API provider for octoDNS";
     homepage = "https://github.com/octodns/octodns-powerdns/";
-    changelog = "https://github.com/octodns/octodns-powerdns/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = teams.octodns.members;
+    changelog = "https://github.com/octodns/octodns-powerdns/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.octodns ];
   };
 }
