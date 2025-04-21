From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollama: 1.28.5 -> 1.33.0
Date: Mon, 21 Apr 2025 19:35:08 +0000
Message-ID: <400439.rc2052903602@nixpkgs.nixlore.dev>
In-Reply-To: <400439.rc2051964022@nixpkgs.nixlore.dev>
References: <400439@nixpkgs.nixlore.dev> <400439.rc2051964022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400439#discussion_r2052903602
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
> @@ -7,27 +7,28 @@
> [...]
> -  ldFlags = [
> +  ldflags = [
>      "-s"
>      "-w"
> +    "-X main.Version=${version}"
> +  ];
> +
> +  patches = [

Added `nix-update-script`. I can't get the `versionCheckHook` (or `testers.testVersion`) to work. `versionCheckHook` calls the package with `env -i` so there's no `$HOME` variable set. It looks like `testers.testVersion` sets `$HOME` to a non-writable directory before calling `gollama`. Either way, a non-zero exit code is produced when running `gollama -v` which is causing version check to fail. For now, I've removed the version check.

Do you have any thoughts about how this could be worked around? If upstream moved the flag handling code (for `-v`, `-h` and similar to before the code that creates config files in `$HOME` it might work, but that's a change upstream would have to make.
