From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Papersize (Python module)
Date: Thu, 04 Jul 2024 11:20:23 +0000
Message-ID: <284873.c2208725392@nixpkgs.nixlore.dev>
In-Reply-To: <284873@nixpkgs.nixlore.dev>
References: <284873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284873#issuecomment-2208725392
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@usul0184 here you go, this should work:
```diff
diff --git a/pkgs/development/python-modules/papersize/default.nix b/pkgs/development/python-modules/papersize/default.nix
new file mode 100644
index 000000000000..1bba02c091da
--- /dev/null
+++ b/pkgs/development/python-modules/papersize/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildPythonPackage, babel, hatchling, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "papersize";
+  version = "1.5.0";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-EVXHH+iN2qTBsr+obK4aXvmQTIcHRFgTubh9Z+hdzcs=";
+  };
+
+  nativeBuildInputs = [ babel hatchling ];
+
+  preBuild = ''
+    python3 ./tools/hatch_build_babel.py
+  '';
+
+  pythonImportsCheck = [ "papersize" ];
+
+  meta = with lib; {
+    description = "Paper size related tools";
+    homepage = "https://pypi.org/project/papersize";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4837be366cb2..84e6a93e0d45 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9565,6 +9565,8 @@ self: super: with self; {
 
   papermill = callPackage ../development/python-modules/papermill { };
 
+  papersize = callPackage ../development/python-modules/papersize { };
+
   openpaperwork-core = callPackage ../applications/office/paperwork/openpaperwork-core.nix { };
   openpaperwork-gtk = callPackage ../applications/office/paperwork/openpaperwork-gtk.nix { };
   paperwork-backend = callPackage ../applications/office/paperwork/paperwork-backend.nix { };

```
