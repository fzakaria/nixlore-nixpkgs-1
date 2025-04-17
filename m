From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Thu, 17 Apr 2025 09:22:26 +0000
Message-ID: <398653.rc2048577703@nixpkgs.nixlore.dev>
In-Reply-To: <398653.patch.83c1b8dce355@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev> <398653.patch.83c1b8dce355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#discussion_r2048577703
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
> @@ -54,27 +53,35 @@ buildPythonPackage rec {
> [...]
> +    rm -rf pyopencl
>    '';
>  
> -  # https://github.com/inducer/pyopencl/issues/784 Note that these failing
> -  # tests are all the tests that are available.
> -  doCheck = false;
> +  # pocl not available on Darwin platform
> +  doCheck = true;

```suggestion
  # pocl not available on Darwin platform
  doCheck = true;
```

This is the default (no-op)
