From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkPythonEditablePackage: init
Date: Tue, 03 Sep 2024 22:12:34 +0000
Message-ID: <339228.rc1742763704@nixpkgs.nixlore.dev>
In-Reply-To: <339228.rc1741909568@nixpkgs.nixlore.dev>
References: <339228@nixpkgs.nixlore.dev> <339228.rc1741909568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339228#discussion_r1742763704
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -374,6 +374,40 @@ mkPythonMetaPackage {
> [...]
>  
> +#### `mkPythonEditablePackage` function {#mkpythoneditablepackage-function}
> +
> +When developing Python packages it's common to install packages in [editable mode](https://setuptools.pypa.io/en/latest/userguide/development_mode.html).
> +Like `mkPythonMetaPackage` this function exists to create an otherwise empty package, but also containing a pointer to an impure location outside the Nix store that can be changed without rebuilding.
> +
> +Note that overriding packages deeper in the dependency graph _can_ work, but it's not the primary usecase and overriding existing packages can make others break in unexpected ways.
> +

> I think we should more explicitly mention that our "editable package" always uses hatchlings, either here on in a comment inside the nix source.

Added a note, also explaining that build systems becomes runtime dependencies.
