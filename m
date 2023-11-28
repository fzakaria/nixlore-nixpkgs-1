From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add "Organizing packages with callPackage" chapter
Date: Tue, 28 Nov 2023 22:24:23 +0000
Message-ID: <270696.rc1408492326@nixpkgs.nixlore.dev>
In-Reply-To: <270696.patch.9edc010c01b9@nixpkgs.nixlore.dev>
References: <270696@nixpkgs.nixlore.dev> <270696.patch.9edc010c01b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270696#discussion_r1408492326
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/organizing.chapter.md b/doc/using/organizing.chapter.md
> @@ -0,0 +1,96 @@
> [...]
> +::: {.note}
> +`pkgs.newScope` is used to construct the new scope's `callPackage` function. When `pkgs.newScope` is called with a set of extra arguments for `callPackage` to use, it returns a new [`callPackage` function](#sec-callpackage). `pkgs.newScope` is defined roughly like this:
> +
> +```nix
> +newScope = extra: lib.callPackageWith (pkgs // extra)
> +```
> +
> +The [`lib.extends`](#function-library-lib.fixedPoints.extends) fixed-point function is used to pass the newly constructed scope (`self`) to `newScope` while making the `callPackage` function produced by `newScope` available in `self` when the scope is being constructed.

This seems to be an implementation detail of the library function, and confused me as of why this is important to know here if we're supposed to get informed on what's there to deal with packages.

 ```suggestion
```
