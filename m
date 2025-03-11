From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shen-sbcl: 3.0.3 -> 39.1
Date: Tue, 11 Mar 2025 09:51:04 +0000
Message-ID: <380807.rc1988844069@nixpkgs.nixlore.dev>
In-Reply-To: <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
References: <380807@nixpkgs.nixlore.dev> <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380807#discussion_r1988844069
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shen-sbcl/package.nix b/pkgs/by-name/sh/shen-sbcl/package.nix
> @@ -1,43 +1,40 @@
> [...]
> +    install -Dm755 sbcl-shen.exe $out/bin/shen-sbcl
>  
> -  installPhase = ''
> -    install -m755 -D bin/sbcl/shen $out/bin/shen-sbcl
> +    runHook postInstall
>    '';
>  
>    meta = with lib; {

Nit: `with lib;` is legacy code and can be removed. See https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242

Remember to change `license = licenses.bsd3;` to `license = lib.licenses.bsd3;`
