From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sun, 19 Jan 2025 03:09:52 +0000
Message-ID: <369259.rc1921402402@nixpkgs.nixlore.dev>
In-Reply-To: <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1921402402
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    # HACK: I didn't look too far into the Python installer, but I couldn't
> +    # find a way to get a proper output directory structure without a patch.
> +    # Using --destdir instead of --prefix results in the installer thinking
> +    # that $out is actually the root of the filesystem, and ends up installing
> +    # files to $out$out and $out${python3}. Setting DESTDIR to an empty string
> +    # is also not an option, since then the installer would try to install the
> +    # python package files into python3's store path instead of $out.
> +    ./makefile-installer-prefix.patch

Thanks for adding this comment. It really does help.

I believe the issue here is that the `python -m installer` call in the makefile is _a)_ unconditionally using `--destdir` and _b)_ never using `--prefix`. Ideally, it'd use both, but only when the respective variable is non-empty.

I managed to clean things up a little with the following patch against your PR, which also takes #65718 into account:

```diff
diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/makefile-installer-prefix.patch b/pkgs/by-name/um/umu-launcher-unwrapped/makefile-installer-prefix.patch
index 726a52c0c320..8de707116b60 100644
--- a/pkgs/by-name/um/umu-launcher-unwrapped/makefile-installer-prefix.patch
+++ b/pkgs/by-name/um/umu-launcher-unwrapped/makefile-installer-prefix.patch
@@ -7,7 +7,7 @@ index b82053d..3e4379e 100644
  	$(info :: Installing umu )
  	install -d $(DESTDIR)$(PYTHONDIR)/$(INSTALLDIR)
 -	$(PYTHON_INTERPRETER)  -m installer --destdir=$(DESTDIR) $(OBJDIR)/*.whl
-+	$(PYTHON_INTERPRETER)  -m installer --prefix=$(DESTDIR) $(OBJDIR)/*.whl
++	$(PYTHON_INTERPRETER)  -m installer --prefix=$(PREFIX) $(OBJDIR)/*.whl
  
  ifeq ($(FLATPAK), xtrue)
  umu-install: version-install umu-dist-install
diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
index dba34aa119e4..5d092b6448a5 100644
--- a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
@@ -22,13 +22,9 @@ python3Packages.buildPythonPackage rec {
     # This should fail, and be removed for releases after 1.1.4,
     # see Open-Wine-Components/umu-launcher#289
     (replaceVars ./no-umu-version-json.patch { inherit version; })
-    # HACK: I didn't look too far into the Python installer, but I couldn't
-    # find a way to get a proper output directory structure without a patch.
-    # Using --destdir instead of --prefix results in the installer thinking
-    # that $out is actually the root of the filesystem, and ends up installing
-    # files to $out$out and $out${python3}. Setting DESTDIR to an empty string
-    # is also not an option, since then the installer would try to install the
-    # python package files into python3's store path instead of $out.
+    # Patch the python installer call to use --prefix instead of --destdir
+    # To upstream this, we'd need to conditionally apply --destdir and --prefix
+    # when the respective variables are set
     ./makefile-installer-prefix.patch
   ];
 
@@ -47,15 +43,12 @@ python3Packages.buildPythonPackage rec {
   pyproject = false;
   configureScript = "./configure.sh";
 
-  # We override RELEASEDIR to avoid a git command that is normally used to get
-  # the current version or commit.
   makeFlags = [
-    "RELEASEDIR=${pname}-${version}"
+    "PYTHONDIR=$(PREFIX)/${python3Packages.python.sitePackages}"
     "PYTHON_INTERPRETER=${lib.getExe python3Packages.python}"
+    # Override RELEASEDIR to avoid running `git describe`
+    "RELEASEDIR=${pname}-${version}"
     "SHELL_INTERPRETER=${lib.getExe bash}"
-    "PREFIX="
-    "PYTHONDIR=/${python3Packages.python.sitePackages}"
-    "DESTDIR=${placeholder "out"}"
   ];
 
   meta = {
```
