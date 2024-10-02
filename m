From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdoutisatty: init at 1.0
Date: Wed, 02 Oct 2024 23:41:27 +0000
Message-ID: <345558.rc1785397230@nixpkgs.nixlore.dev>
In-Reply-To: <345558.patch.577ab4198e26@nixpkgs.nixlore.dev>
References: <345558@nixpkgs.nixlore.dev> <345558.patch.577ab4198e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345558#discussion_r1785397230
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stdoutisatty/package.nix b/pkgs/by-name/st/stdoutisatty/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +        set -x
> +        mkdir somedir
> +        ln -s somedir somelink
> +
> +        color_auto=$(ls -1 --color=auto)
> +        color_always=$(ls -1 --color=always)
> +
> +        ${finalAttrs.finalPackage}/bin/${finalAttrs.meta.mainProgram} \

```suggestion
        ${lib.getExe finalAttrs.finalPackage} \
```
