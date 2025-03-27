From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weylus: unstable-2022-06-07 -> 0.11.4-unstable-2025-02-24; modernize derivation; move to by-name
Date: Thu, 27 Mar 2025 08:51:29 +0000
Message-ID: <391603.rc2015980489@nixpkgs.nixlore.dev>
In-Reply-To: <391603.rc2013563263@nixpkgs.nixlore.dev>
References: <391603@nixpkgs.nixlore.dev> <391603.rc2013563263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391603#discussion_r2015980489
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -1,121 +1,114 @@
> [...]
> -    mainProgram = "weylus";
>      homepage = "https://github.com/H-M-H/Weylus";
> -    license = with licenses; [ agpl3Only ];
> -    maintainers = with maintainers; [ lom ];
> +    license = with lib.licenses; [ agpl3Only ];
> +    mainProgram = "weylus";
> +    maintainers = with lib.maintainers; [ lom ];
> +    platforms = lib.platforms.linux;

Makes sense, and with the lastest commit, it's not even broken on darwin.
Tho there is this weird warning that I don't know if something can be done about:
```
Warning: supplying the --target arm64-apple-darwin != aarch64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
```
