From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shen-sbcl: 3.0.3 -> 39.1
Date: Mon, 17 Feb 2025 15:09:41 +0000
Message-ID: <380807.rc1958394999@nixpkgs.nixlore.dev>
In-Reply-To: <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
References: <380807@nixpkgs.nixlore.dev> <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380807#discussion_r1958394999
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shen-sbcl/package.nix b/pkgs/by-name/sh/shen-sbcl/package.nix
> @@ -1,43 +1,36 @@
> [...]
> +  src = fetchzip {
> +    url = "https://www.shenlanguage.org/Download/${kernel-version}.zip";
> +    sha256 = "sha256-reN9avgYGYCMiA5BeHLhRK51liKF2ctqIgxf+4IWjVY=";
> +  };
> +  dontStrip = true; # necessary to prevent runtime errors with sbcl
> +  dontConfigure = true;
> +  buildPhase = ''
> +    sbcl --noinform --no-sysinit --no-userinit --load install.lsp

```suggestion
  buildPhase = ''
    runHook preBuild

    sbcl --noinform --no-sysinit --no-userinit --load install.lsp

    runHook postBuild
```
We have to run `preBuild` and `postBuild` here in case downstream users override them.
