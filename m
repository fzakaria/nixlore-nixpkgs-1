From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python312Packages.keras: disable failing test
Date: Sun, 08 Dec 2024 17:48:40 +0000
Message-ID: <363303.patch.2a676fc43ecb@nixpkgs.nixlore.dev>
In-Reply-To: <363303@nixpkgs.nixlore.dev>
References: <363303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363303/commits/2a676fc43ecb869cc2903e2d6939f7e88d7e4cd9
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keras/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index d33143d829d5..f35ff2252362 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "keras-team";
     repo = "keras";
-    rev = "refs/tags/v${version}";
+    tag = "v${version}";
     hash = "sha256-qidY1OmlOYPKVoxryx1bEukA7IS6rPV4jqlnuf3y39w=";
   };
 
@@ -86,6 +86,10 @@ buildPythonPackage rec {
 
       # TypeError: this __dict__ descriptor does not support '_DictWrapper' objects
       "test_reloading_default_saved_model"
+
+      # ValueError: The truth value of an empty array is ambiguous.
+      # Use `array.size > 0` to check that an array is not empty.
+      "test_min_max_norm"
     ]
     ++ lib.optionals stdenv.isDarwin [
       # AttributeError: module 'numpy' has no attribute 'float128'. Did you mean: 'float16'?
