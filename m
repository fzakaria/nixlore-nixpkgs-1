From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rime-wanxiang: add data updater
Date: Fri, 20 Jun 2025 04:12:42 +0000
Message-ID: <418310.rc2158003564@nixpkgs.nixlore.dev>
In-Reply-To: <418310.patch.1e8f0fd84eef@nixpkgs.nixlore.dev>
References: <418310@nixpkgs.nixlore.dev> <418310.patch.1e8f0fd84eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418310#discussion_r2158003564
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
> @@ -20,14 +25,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>  
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    rm -r .github custom LICENSE squirrel.yaml weasel.yaml *.md *.trime.yaml
> +
> +    runHook postPatch
> +  '';

It was my fault to put these in `installPhase`. But `patchPhase` is mainly designed for `diff` patches, and not very proper here either. Generally, this kind of source filtering/transforming processes are put in `postPatch` or one of later `pre*`.
