From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_python312Packages.uranium_4.12.0_=E2=86=92_5.9.?= =?utf-8?q?0?=
Date: Mon, 13 Jan 2025 22:35:59 +0000
Message-ID: <373581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373581
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

python312Packages.uranium

### Upstream version

5.9.0

### Nixpkgs version

4.12.0

### Changelog

_No response_

### Notify maintainers

@gebner @abbradar 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

This is how far I've got.
```diff
diff --git a/pkgs/development/python-modules/uranium/default.nix b/pkgs/development/python-modules/uranium/default.nix
index 3084b3018a0d..245644ba8d6e 100644
--- a/pkgs/development/python-modules/uranium/default.nix
+++ b/pkgs/development/python-modules/uranium/default.nix
@@ -4,19 +4,20 @@
   fetchFromGitHub,
   python,
   cmake,
-  pyqt5,
+  pyqt6,
   numpy,
+  numpy-stl,
   scipy,
   shapely,
-  libarcus,
   cryptography,
   doxygen,
   gettext,
-  pythonOlder,
+  colorlog,
+  pyclipper,
 }:
 
 buildPythonPackage rec {
-  version = "4.12.0";
+  version = "5.9.0";
   pname = "uranium";
   format = "other";
 
@@ -24,22 +25,22 @@ buildPythonPackage rec {
     owner = "Ultimaker";
     repo = "Uranium";
     rev = version;
-    hash = "sha256-SE9xqrloPXIRTJiiqUdRKFmb4c0OjmJK5CMn6VXMFmk=";
+    hash = "sha256-sjrDR7f5TETy5jkX8O3NQOGUqEAlQX43rFdfWUlwkZY=";
   };
 
-  disabled = pythonOlder "3.5.0";
-
   buildInputs = [
     python
     gettext
   ];
-  propagatedBuildInputs = [
-    pyqt5
+  dependencies = [
+    pyqt6
     numpy
+    numpy-stl
     scipy
     shapely
-    libarcus
     cryptography
+    colorlog
+    pyclipper
   ];
   nativeBuildInputs = [
     cmake
```


### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [X] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373581
