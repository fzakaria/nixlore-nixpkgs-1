From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-wd: init at 0.7.0
Date: Sat, 25 May 2024 07:21:56 +0000
Message-ID: <312784.rc1614418264@nixpkgs.nixlore.dev>
In-Reply-To: <312784.patch.7e0772313acd@nixpkgs.nixlore.dev>
References: <312784@nixpkgs.nixlore.dev> <312784.patch.7e0772313acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312784#discussion_r1614418264
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-wd/package.nix b/pkgs/by-name/zs/zsh-wd/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  strictDeps = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -Dm555 wd.plugin.zsh $out/share/wd/wd.plugin.zsh
> +    install -Dm555 wd.sh $out/share/wd/wd.sh
> +    install -Dm555 _wd.sh $out/share/wd/_wd.sh
> +    install -Dm444 wd.1 $out/share/wd/man/man1/wd.1

```suggestion
    installManpage wd.1
```

(needing `installShellFiles`)
