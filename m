From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Tue, 29 Apr 2025 13:11:29 +0000
Message-ID: <397658.rc2066335170@nixpkgs.nixlore.dev>
In-Reply-To: <397658.r2803292758@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.r2803292758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2066335170
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/libraries.py b/pkgs/development/python-modules/fmpy/libraries.py
> @@ -0,0 +1,11 @@
> [...]
> +
> +library_dir = '@cvode@'
> +
> +# load SUNDIALS shared libraries
> +sundials_nvecserial     = cdll.LoadLibrary(os.path.join(library_dir, 'lib', 'libsundials_nvecserial'     + sharedLibraryExtension))
> +sundials_sunmatrixdense = cdll.LoadLibrary(os.path.join(library_dir, 'lib', 'libsundials_sunmatrixdense' + sharedLibraryExtension))
> +sundials_sunlinsoldense = cdll.LoadLibrary(os.path.join(library_dir, 'lib', 'libsundials_sunlinsoldense' + sharedLibraryExtension))
> +sundials_cvode          = cdll.LoadLibrary(os.path.join(library_dir, 'lib', 'libsundials_cvode'          + sharedLibraryExtension))

I opened upstream's version of this file, and I saw it is almost identical. I'd recommend using a patch instead, and use `replaceVars` to substitute the Nix path to `cvode`... Whether the patch applies or not, will help you maintain compatibility with potential changes to the file at upstream, which might be extended in the future. There's also a common recommendation to use a minimal as possible patch, such that it'd be applied easily in the far future:


```patch
diff --git i/src/fmpy/sundials/libraries.py w/src/fmpy/sundials/libraries.py
index ebf694e..2c63aec 100644
--- i/src/fmpy/sundials/libraries.py
+++ w/src/fmpy/sundials/libraries.py
@@ -9,6 +9,7 @@ if platform_tuple == 'aarch64_darwin':
     library_dir = library_dir / 'x86_64-darwin'
 else:
     library_dir = library_dir / platform_tuple
+library_dir = "@cvode@"
 
 # load SUNDIALS shared libraries
 sundials_nvecserial     = cdll.LoadLibrary(str(library_dir / f'sundials_nvecserial{sharedLibraryExtension}'))
```
