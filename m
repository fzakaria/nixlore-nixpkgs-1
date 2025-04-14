From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.craft-platforms: 0.7.0 -> 0.7.1
Date: Mon, 14 Apr 2025 13:35:58 +0000
Message-ID: <398565.patch.f38b8836f614@nixpkgs.nixlore.dev>
In-Reply-To: <398565@nixpkgs.nixlore.dev>
References: <398565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398565/commits/f38b8836f61450f78b06a591869467097ecd4bef
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/craft-platforms/default.nix         | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/craft-platforms/default.nix b/pkgs/development/python-modules/craft-platforms/default.nix
index c00db93c93f8..375fac3aaef2 100644
--- a/pkgs/development/python-modules/craft-platforms/default.nix
+++ b/pkgs/development/python-modules/craft-platforms/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "craft-platforms";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "canonical";
     repo = "craft-platforms";
     tag = version;
-    hash = "sha256-BFs+LqcJWqKMgEr7IzyP5qME+zaV6EFc79ustOB1Cno=";
+    hash = "sha256-+7uaN+ePu+88goPCj9KM3dKhTwV2erP0/Fg05LqOWPg=";
   };
 
   postPatch = ''
@@ -47,6 +47,12 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [ "tests/unit" ];
 
+  disabledTests = [
+    # Attempts to get distro information, and expects "ubuntu-ish"
+    # information to be returned, which doesn't work under NixOS
+    "test_fuzz_get_platforms_build_plan_single_base"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
