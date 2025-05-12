From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.google-geo-type: add passthru.updateScript
Date: Mon, 12 May 2025 20:50:53 +0000
Message-ID: <406564.patch.32b6c2309442@nixpkgs.nixlore.dev>
In-Reply-To: <406564@nixpkgs.nixlore.dev>
References: <406564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406564/commits/32b6c230944245b7ad0371877755a5fdc2a78ca7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-geo-type/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/google-geo-type/default.nix b/pkgs/development/python-modules/google-geo-type/default.nix
index 9dc53079caf6..799aa784e8bf 100644
--- a/pkgs/development/python-modules/google-geo-type/default.nix
+++ b/pkgs/development/python-modules/google-geo-type/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
   google-api-core,
   google-auth,
   lib,
@@ -39,6 +40,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  passthru.updateScript = gitUpdater { rev-prefix = "google-geo-type-v"; };
+
   meta = {
     changelog = "https://github.com/googleapis/google-cloud-python/blob/${src.tag}/packages/google-geo-type/CHANGELOG.md";
     description = "Google Geo Type API client library";
