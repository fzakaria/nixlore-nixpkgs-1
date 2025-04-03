From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eza: minor clean up
Date: Thu, 03 Apr 2025 16:47:34 +0000
Message-ID: <395573.rc2027400792@nixpkgs.nixlore.dev>
In-Reply-To: <395573.rc2027389336@nixpkgs.nixlore.dev>
References: <395573@nixpkgs.nixlore.dev> <395573.rc2027389336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395573#discussion_r2027400792
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/eza/package.nix b/pkgs/by-name/ez/eza/package.nix
> @@ -70,14 +70,14 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    maintainers = with maintainers; [
> +    maintainers = with lib.maintainers; [
>        cafkafk
>        _9glenda
>        sigmasquadron
>      ];
> -    platforms = platforms.unix ++ platforms.windows;
> +    platforms = with lib.platforms; unix ++ windows;

Perhaps something like this?

```nix
platforms = with lib.systems.inspect; matchAnyAttrs (with patterns; [ isUnix isWindows ]);
```
