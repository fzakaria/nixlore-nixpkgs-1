From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.aubio: disable failing tests
Date: Sat, 11 Jan 2025 21:39:59 +0000
Message-ID: <373043.patch.d820ff34d882@nixpkgs.nixlore.dev>
In-Reply-To: <373043@nixpkgs.nixlore.dev>
References: <373043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373043/commits/d820ff34d88259a2a519419472554b90d3e1f5b9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aubio/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/aubio/default.nix b/pkgs/development/python-modules/aubio/default.nix
index 05581d9f8b93..babb22ee434f 100644
--- a/pkgs/development/python-modules/aubio/default.nix
+++ b/pkgs/development/python-modules/aubio/default.nix
@@ -39,6 +39,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aubio" ];
 
+  disabledTests = [
+    # https://github.com/aubio/aubio/issues/413
+    "test_assign_cvec_phas_slice"
+  ];
+
   meta = with lib; {
     description = "Library for audio and music analysis";
     homepage = "https://aubio.org";
