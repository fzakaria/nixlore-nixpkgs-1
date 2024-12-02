From: "antares" <antares@alyr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mypy: 1.11.2 -> 1.13.0
Date: Mon, 02 Dec 2024 12:08:57 +0000
Message-ID: <361064.patch.e9c40040a4e1@nixpkgs.nixlore.dev>
In-Reply-To: <361064@nixpkgs.nixlore.dev>
References: <361064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361064/commits/e9c40040a4e1b450021c21102e923f57579983ac
X-GitHub-Login: Antares0982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mypy/default.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index e43f0e1bd1a2..760513a92a3b 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   gitUpdater,
   pythonAtLeast,
   pythonOlder,
@@ -33,27 +32,19 @@
 
 buildPythonPackage rec {
   pname = "mypy";
-  version = "1.11.2";
+  version = "1.13.0";
   pyproject = true;
 
-  # mypy doesn't support python313 yet
-  # https://github.com/python/mypy/issues/17264
-  disabled = pythonOlder "3.8" || pythonAtLeast "3.13";
+  disabled = pythonOlder "3.8" || pythonAtLeast "3.14";
 
   src = fetchFromGitHub {
     owner = "python";
     repo = "mypy";
     rev = "refs/tags/v${version}";
-    hash = "sha256-5gfqIBtI/G5HARYdXHjYNYNRxeNgrk9dnpSgvMSu9bw=";
+    hash = "sha256-P2Ozmj7/7QBmjlveHLsNdYgUAerg0qOoa8pO0iQc5os=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "python3.12.7-compat.patch";
-      url = "https://github.com/python/mypy/commit/1a2c8e2a4df21532e4952191cad74ae50083f4ad.patch";
-      hash = "sha256-GBQPTkdoLeErjbRUjZBFEwvCcN/WzC3OYVvou6M+f80=";
-    })
-  ];
+  patches = [ ];
 
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
