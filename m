From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] octodns-providers.cloudflare: 0.0.9 -> 1.0.0
Date: Mon, 05 May 2025 19:26:33 +0000
Message-ID: <404452.patch.ad192fc81dc0@nixpkgs.nixlore.dev>
In-Reply-To: <404452@nixpkgs.nixlore.dev>
References: <404452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404452/commits/ad192fc81dc081abc855c48005360ae4800a8105
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/octodns/octodns-cloudflare/compare/refs/tags/v0.0.9...refs/tags/v1.0.0

Changelog: https://github.com/octodns/octodns-cloudflare/blob/v1.0.0/CHANGELOG.md
---
 .../oc/octodns/providers/cloudflare/package.nix       | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/cloudflare/package.nix b/pkgs/by-name/oc/octodns/providers/cloudflare/package.nix
index 9dbd63e272d5..21b69d8166ad 100644
--- a/pkgs/by-name/oc/octodns/providers/cloudflare/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/cloudflare/package.nix
@@ -12,14 +12,16 @@
 
 buildPythonPackage rec {
   pname = "octodns-cloudflare";
-  version = "0.0.9";
+  version = "1.0.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.9";
+
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-cloudflare";
     tag = "v${version}";
-    hash = "sha256-VHmi/ClCZCruz0wSSZC81nhN7i31vK29TsYzyrRJNTY=";
+    hash = "sha256-8ORqUGmbmKQ1QbGLi3TFF9DCgF/raSpSEFZ62NfNAOQ=";
   };
 
   build-system = [
@@ -41,8 +43,9 @@ buildPythonPackage rec {
   meta = {
     description = "Cloudflare API provider for octoDNS";
     homepage = "https://github.com/octodns/octodns-cloudflare/";
-    changelog = "https://github.com/octodns/octodns-cloudflare/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/octodns/octodns-cloudflare/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = lib.teams.octodns.members ++ [ lib.maintainers.ret2pop ];
+    maintainers = [ lib.maintainers.ret2pop ];
+    teams = [ lib.teams.octodns ];
   };
 }
