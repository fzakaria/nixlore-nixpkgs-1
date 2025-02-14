From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.librosa: mark as broken on aarch64-linux
Date: Fri, 14 Feb 2025 17:02:19 +0000
Message-ID: <382097.patch.6d79b0b9f33c@nixpkgs.nixlore.dev>
In-Reply-To: <382097@nixpkgs.nixlore.dev>
References: <382097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382097/commits/6d79b0b9f33c6c3346f964f4598eaa89ecd9a5fd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/librosa/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index 2e3ea5640e19..2479c885aaee 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -32,12 +32,13 @@
   pytestCheckHook,
   resampy,
   samplerate,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "librosa";
   version = "0.10.2.post1";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "librosa";
@@ -94,12 +95,9 @@ buildPythonPackage rec {
     pytestCheckHook
     resampy
     samplerate
+    writableTmpDirAsHomeHook
   ] ++ optional-dependencies.matplotlib;
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests =
     [
       # requires network access
@@ -137,5 +135,10 @@ buildPythonPackage rec {
     changelog = "https://github.com/librosa/librosa/releases/tag/${version}";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ GuillaumeDesforges ];
+    badPlatforms = [
+      # Several non-deterministic occurances of "Fatal Python error: Segmentation fault", both in
+      # numpy's and in this package's code.
+      "aarch64-linux"
+    ];
   };
 }
