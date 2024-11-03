From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: refactor new sdk pattern; switch to apple-sdk_15; 7.1.4 -> 7.1.5
Date: Sun, 03 Nov 2024 14:56:12 +0000
Message-ID: <352621.rc1827000103@nixpkgs.nixlore.dev>
In-Reply-To: <352621.patch.af9131fa6de1@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev> <352621.patch.af9131fa6de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621#discussion_r1827000103
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yabai/package.nix b/pkgs/by-name/ya/yabai/package.nix
> @@ -74,35 +55,28 @@ stdenv'.mkDerivation (finalAttrs: {
> [...]
> -        # `NSScreen::safeAreaInsets` is only available on macOS 12.0 and above, which frameworks aren't packaged.
> -        # When a lower OS version is detected upstream just returns 0, so we can hardcode that at compile time.
> -        # https://github.com/koekeishiya/yabai/blob/v4.0.2/src/workspace.m#L109
> -        substituteInPlace src/workspace.m \
> -        --replace 'return screen.safeAreaInsets.top;' 'return 0;'
> +        --replace-fail "-arch arm64e" "" \
> +        --replace-fail "-arch arm64" "" \
> +        --replace-fail "clang" "${stdenv.cc.targetPrefix}clang"

```suggestion
        --replace-fail "-arch arm64" ""
```

I thinks this line is not necessary, and probably wrong. I've check using:

```
$ nix develop -f . yabai
$ cd /tmp
$ mkdir yabai
$ cd yabai
$ genericBuild
```

and check the `makefile` after build, this line does nothing, it seems `${stdenv.cc.targetPrefix}` resolved to empty string.

```
$ nix repl -f default.nix
Type :? for help.
Loading installable ''...
Added 22645 variables.
nix-repl> "${stdenv.cc.targetPrefix}"
""
```
