From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] matplotlib-numpy_2: init at 3.9.0
Date: Mon, 15 Jul 2024 17:45:32 +0000
Message-ID: <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
In-Reply-To: <327437@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437/commits/d4f72255c14b3cdd372d3e50971b006e99067cf6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matplotlib/default.nix | 6 +++++-
 pkgs/top-level/python-packages.nix                     | 4 ++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 66436a2d2669..d5d69535ca73 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -115,9 +115,13 @@ buildPythonPackage rec {
   # With the following patch we just hard-code these paths into the install
   # script.
   postPatch =
-    ''
+    # Allows you to override it with numpy_2 and be sure you use a consistent
+    # numpy in the build
+    lib.optionalString (!numpy.isNumpy2) ''
       substituteInPlace pyproject.toml \
         --replace-fail '"numpy>=2.0.0rc1,<2.3",' ""
+    ''
+    + ''
       patchShebangs tools
     ''
     + lib.optionalString (stdenv.isLinux && interactive) ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 55584a5f550a..56655ed14bec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7456,6 +7456,10 @@ self: super: with self; {
     inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa;
     ghostscript = pkgs.ghostscript_headless;
   };
+  matplotlib-numpy_2 = matplotlib.override {
+    numpy = numpy_2;
+    contourpy = contourpy-numpy_2;
+  };
 
   matplotlib-inline = callPackage ../development/python-modules/matplotlib-inline { };
 
