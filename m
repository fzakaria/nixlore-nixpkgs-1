From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.google-maps-routing: add passthru.updateScript
Date: Mon, 12 May 2025 20:50:52 +0000
Message-ID: <406564.patch.b3c02c1cacbd@nixpkgs.nixlore.dev>
In-Reply-To: <406564@nixpkgs.nixlore.dev>
References: <406564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406564/commits/b3c02c1cacbdcca314fce3bf2aca5b84dd801946
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/google-maps-routing/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/google-maps-routing/default.nix b/pkgs/development/python-modules/google-maps-routing/default.nix
index 44f9937339ce..96bfbc5fa606 100644
--- a/pkgs/development/python-modules/google-maps-routing/default.nix
+++ b/pkgs/development/python-modules/google-maps-routing/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
   google-api-core,
   google-auth,
   google-geo-type,
@@ -43,6 +44,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  passthru.updateScript = gitUpdater { rev-prefix = "google-maps-routing-v"; };
+
   meta = {
     changelog = "https://github.com/googleapis/google-cloud-python/blob/${src.tag}/packages/google-maps-routing/CHANGELOG.md";
     description = "Google Maps Routing API client library";
