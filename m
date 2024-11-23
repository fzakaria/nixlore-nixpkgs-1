From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: fixes for strictDeps = true
Date: Sat, 23 Nov 2024 02:08:50 +0000
Message-ID: <355844.rc1855005927@nixpkgs.nixlore.dev>
In-Reply-To: <355844.patch.12836c78ba01@nixpkgs.nixlore.dev>
References: <355844@nixpkgs.nixlore.dev> <355844.patch.12836c78ba01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355844#discussion_r1855005927
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus-python/default.nix b/pkgs/development/python-modules/dbus-python/default.nix
> @@ -90,7 +90,7 @@ lib.fix (
>      checkPhase = ''
>        runHook preCheck
>  
> -      meson test -C _meson-build --no-rebuild --print-errorlogs
> +      meson test -C _meson-build --no-rebuild --print-errorlogs --timeout-multiplier 0

```suggestion
      meson test -C _meson-build --no-rebuild --print-errorlogs
```

not required due to https://github.com/NixOS/nixpkgs/pull/356589
