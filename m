From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isisdl: init at 1.3.20
Date: Sun, 19 May 2024 17:46:19 +0000
Message-ID: <312629.rc1606075126@nixpkgs.nixlore.dev>
In-Reply-To: <312629.rc1605911966@nixpkgs.nixlore.dev>
References: <312629@nixpkgs.nixlore.dev> <312629.rc1605911966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312629#discussion_r1606075126
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isisdl/package.nix b/pkgs/by-name/is/isisdl/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "1.3.20";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-s0vGCJVSa6hf6/sIhzmaxpziP4izoRwcZfxvm//5inY=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [

Ah, it looks like it should actually be

```diff
diff --git a/pkgs/by-name/is/isisdl/package.nix b/pkgs/by-name/is/isisdl/package.nix
index 58589fa2d901..3656c135eff1 100644
--- a/pkgs/by-name/is/isisdl/package.nix
+++ b/pkgs/by-name/is/isisdl/package.nix
@@ -6,31 +6,48 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "isisdl";
   version = "1.3.20";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-s0vGCJVSa6hf6/sIhzmaxpziP4izoRwcZfxvm//5inY=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  pyproject = true;
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  nativeBuildInputs = with python3Packages; [
+    pythonRelaxDepsHook
+  ];
+
+  dependencies = with python3Packages; [
     cryptography
     requests
     pyyaml
     packaging
     colorama
     pyinotify
     distro
     psutil
   ];
 
+  pythonRelaxDeps = [
+    "cryptography"
+    "requests"
+    "packaging"
+    "distro"
+  ];
+
   buildInputs = [
```

Though I'm a little surprised that the dependency versions weren't checked without `pyproject = true`
