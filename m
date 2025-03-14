From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Fri, 14 Mar 2025 21:47:16 +0000
Message-ID: <303690.rc1996326127@nixpkgs.nixlore.dev>
In-Reply-To: <303690.r2686881372@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.r2686881372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r1996326127
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doom64ex-plus/package.nix b/pkgs/by-name/do/doom64ex-plus/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      nix-shell -p innoextract.out --run \
> +      'innoextract -g /path/to/installer.exe \
> +      -I DOOM64.WAD -d ~/.local/share/doom64ex-plus'
> +      ```
> +    '';
> +    maintainers = with lib.maintainers; [ keenanweaver ];
> +    mainProgram = "DOOM64EX-Plus";
> +    platforms = lib.platforms.all;

If we are using the `DDOOM_UNIX_INSTALL` then I guess it won't work on non-unix platforms, right?
```suggestion
    platforms = lib.platforms.unix;
```
