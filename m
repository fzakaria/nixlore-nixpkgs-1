From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sun, 19 Jan 2025 05:53:05 +0000
Message-ID: <369259.rc1921469935@nixpkgs.nixlore.dev>
In-Reply-To: <369259.rc1921419615@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.rc1921419615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1921469935
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  patches = [
> +    # This should fail, and be removed for releases after 1.1.4,
> +    # see https://github.com/Open-Wine-Components/umu-launcher/pull/289
> +    (replaceVars ./no-umu-version-json.patch { inherit version; })
> +    # Patch the python installer call to use --prefix instead of --destdir
> +    # Ideally, a change should be upstreamed, that adds both arguments
> +    # if their respective variables are set.

It's merged now, so we can safely use `fetchpatch2`:

```diff
diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/makefile-installer-prefix.patch b/pkgs/by-name/um/umu-launcher-unwrapped/makefile-installer-prefix.patch
deleted file mode 100644
index 890d6537e33c..000000000000
--- a/pkgs/by-name/um/umu-launcher-unwrapped/makefile-installer-prefix.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/Makefile.in b/Makefile.in
-index b82053d..3e4379e 100644
---- a/Makefile.in
-+++ b/Makefile.in
-@@ -90,7 +90,7 @@ umu-dist: $(OBJDIR)/.build-umu-dist
- umu-dist-install: umu-dist
- 	$(info :: Installing umu )
- 	install -d $(DESTDIR)$(PYTHONDIR)/$(INSTALLDIR)
--	$(PYTHON_INTERPRETER)  -m installer --destdir=$(DESTDIR) $(OBJDIR)/*.whl
-+	$(PYTHON_INTERPRETER) -m installer --prefix=$(PREFIX) $(OBJDIR)/*.whl
- 
- ifeq ($(FLATPAK), xtrue)
- umu-install: version-install umu-dist-install
diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
index 357ef7a5d806..1f97d0c31580 100644
--- a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
@@ -1,6 +1,7 @@
 {
   python3Packages,
   fetchFromGitHub,
+  fetchpatch2,
   lib,
   bash,
   hatch,
@@ -22,10 +23,12 @@ python3Packages.buildPythonPackage rec {
     # This should fail, and be removed for releases after 1.1.4,
     # see https://github.com/Open-Wine-Components/umu-launcher/pull/289
     (replaceVars ./no-umu-version-json.patch { inherit version; })
-    # Patch the python installer call to use --prefix instead of --destdir
-    # Ideally, a change should be upstreamed, that adds both arguments
-    # if their respective variables are set.
-    ./makefile-installer-prefix.patch
+    # Patch the python installer call to support PREFIX
+    # see https://github.com/Open-Wine-Components/umu-launcher/pull/343
+    (fetchpatch2 {
+      url = "https://github.com/Open-Wine-Components/umu-launcher/pull/343.diff";
+      hash = "sha256-+h0ao2WUVUUR/AHEtGj5IAIUVivfAc+asnr0632hN74=";
+    })
   ];
 
   nativeBuildInputs = [
```
