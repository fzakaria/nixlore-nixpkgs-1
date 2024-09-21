From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsukimi: init at 0.12.2
Date: Sat, 21 Sep 2024 15:51:42 +0000
Message-ID: <343517.rc1769603675@nixpkgs.nixlore.dev>
In-Reply-To: <343517.rc1769596464@nixpkgs.nixlore.dev>
References: <343517@nixpkgs.nixlore.dev> <343517.rc1769596464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343517#discussion_r1769603675
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsukimi/package.nix b/pkgs/by-name/ts/tsukimi/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +      --replace-fail 'i18n/locale' "$out/share/locale"
> +
> +    substituteInPlace src/main.rs \
> +      --replace-fail '/usr/share/locale' "$out/share/locale"
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share/glib-2.0/schemas

```
       > Executing cargoInstallHook
       > install: cannot create regular file '/nix/store/b0a5a3lr34wafj95s92v7g92gmcj5ilq-tsukimi-0.12.2/share/glib-2.0/schemas/': Not a directory
```

I suppose we should keep it.
