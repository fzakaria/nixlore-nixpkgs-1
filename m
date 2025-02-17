From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shen-sbcl: 3.0.3 -> 39.1
Date: Mon, 17 Feb 2025 14:06:07 +0000
Message-ID: <380807.rc1958297846@nixpkgs.nixlore.dev>
In-Reply-To: <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
References: <380807@nixpkgs.nixlore.dev> <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380807#discussion_r1958297846
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shen-sbcl/package.nix b/pkgs/by-name/sh/shen-sbcl/package.nix
> @@ -1,43 +1,36 @@
> [...]
> -  checkTarget = "test-sbcl";
> -
> -  doCheck = true;
> -
>    installPhase = ''
> -    install -m755 -D bin/sbcl/shen $out/bin/shen-sbcl
> +    mkdir -p $out/bin
> +    cp sbcl-shen.exe $out/bin/shen-sbcl

```suggestion
    runHook preInstall

    install -Dm755 sbcl-shen.exe $out/bin/shen-sbcl

    runHook postInstall
```
See https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases
