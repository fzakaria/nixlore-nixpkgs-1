From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 01:12:42 +0000
Message-ID: <355785.rc1843068822@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1842366429@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1842366429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1843068822
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    pnpm build
> +    sed s+%out%+$out+ ${./porn-vault.sh} > ./porn-vault.sh
> +    sed s+%nodejs%+${nodejs_22}+ -i ./porn-vault.sh
> +    sed s+%izzy%+${izzy}+ -i ./porn-vault.sh

I think [substituteAll](https://nixos.org/manual/nixpkgs/unstable/#fun-substituteAll) would be a better choice here, as it's what LuNeder has basically re-implemented. Could be easily adapted to this

```
nodejs=${nodejs}
izzy=${izzy}
substituteAll ${./porn-vault.sh} "$out"/bin/porn-valut
```

(note: `out` is not set here as it's already an env var)
