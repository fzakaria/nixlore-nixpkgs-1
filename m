From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicity: 3.0.3.2 -> 3.0.4
Date: Wed, 12 Mar 2025 19:51:41 +0000
Message-ID: <389337.patch.4bbe5426caab@nixpkgs.nixlore.dev>
In-Reply-To: <389337@nixpkgs.nixlore.dev>
References: <389337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389337/commits/4bbe5426caab8e915565759ef261e2b2d8e910e7
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicity/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
index bd0a0d618aec..2e15d2aaca06 100644
--- a/pkgs/by-name/du/duplicity/package.nix
+++ b/pkgs/by-name/du/duplicity/package.nix
@@ -22,13 +22,13 @@
 let
   self = python3.pkgs.buildPythonApplication rec {
     pname = "duplicity";
-    version = "3.0.3.2";
+    version = "3.0.4";
 
     src = fetchFromGitLab {
       owner = "duplicity";
       repo = "duplicity";
       rev = "rel.${version}";
-      hash = "sha256-aP2+MIV9EgwGb9detibHzW2AJdbnP+9ur9Y/Irw26qM=";
+      hash = "sha256-FoaKuB0mo2RFksMHnIUx984+h/U0tdvk+bvsuYt3r5g=";
     };
 
     patches = [
@@ -51,9 +51,11 @@ let
           --replace-fail /usr/bin /dev
       '';
 
-    disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-      # uses /tmp/
-      "testing/unit/test_cli_main.py::CommandlineTest::test_intermixed_args"
+    disabledTests = [
+      # fails on some unsupported backends, e.g.
+      # ************* Module duplicity.backends.swiftbackend
+      # duplicity/backends/swiftbackend.py:176: [E0401(import-error), SwiftBackend._put] Unable to import 'swiftclient.service'
+      "test_pylint"
     ];
 
     nativeBuildInputs = [
@@ -62,6 +64,9 @@ let
       python3.pkgs.wrapPython
       wrapGAppsNoGuiHook
       python3.pkgs.setuptools-scm
+      python3.pkgs.pycodestyle
+      python3.pkgs.black
+      python3.pkgs.pylint
     ];
 
     buildInputs = [
