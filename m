From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpac: add ffmpeg support & refactor
Date: Sun, 02 Nov 2025 23:57:59 +0000
Message-ID: <424904.rc2485097028@nixpkgs.nixlore.dev>
In-Reply-To: <424904.patch.62d9589af359@nixpkgs.nixlore.dev>
References: <424904@nixpkgs.nixlore.dev> <424904.patch.62d9589af359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424904#discussion_r2485097028
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
> @@ -5,35 +5,97 @@
> [...]
>    nativeBuildInputs = [
>      pkg-config
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
>      cctools
> +  ]
> +  ++ lib.optionals withFfmpeg [
> +    ffmpeg

This is part of the changes to use the updater.

```suggestion
    channelToUse.ffmpeg-headless
```
