From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: init at init at 9-1
Date: Thu, 14 Mar 2024 16:07:01 +0000
Message-ID: <295785.rc1525141756@nixpkgs.nixlore.dev>
In-Reply-To: <295785.rc1524227440@nixpkgs.nixlore.dev>
References: <295785@nixpkgs.nixlore.dev> <295785.rc1524227440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295785#discussion_r1525141756
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildCommand = ''
> +    runHook preBuild
> +    mkdir -p $out/{bin,opt}
> +    tar -C $out/opt --strip=1 -x -f $src
> +    ln -s $out/opt/toolmanifest.vdf $out/bin/toolmanifest.vdf
> +    install -Dm644 $out/opt/compatibilitytool.vdf $out/bin/compatibilitytool.vdf
> +    substituteInPlace $out/bin/compatibilitytool.vdf \
> +      --replace-fail '"install_path" "."' '"install_path" "${placeholder "out"}/opt"'

Are you talking about revolutionizing packaging (and starting with a totally irrelevant package) or are you talking about improving this package specifically?

There is no case where a user would have to add proton-ge to an environment (e.g. `environment.systemPackages`), even less so an FHS environment. Steam (or any other tool) cannot pick them up from the environment automagically, and I feel like we're slowly entering bikeshedding territory for no reason.

The `extraCompatModules` option (https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/steam.nix#L47C14-L47C82)

```nix
STEAM_EXTRA_COMPAT_TOOLS_PATHS = makeBinPath cfg.extraCompatPackages;
```

would return $out/bin for proton-ge, and unless the module itself has changed, I fail to see a reason to provide a $out/bin output *and* a $out/whatever output. That said, I will not provide any further input on this matter. If you have a choice of default paths (that still provides an $out/bin), lets go with that. Otherwise I'd like to change `$out/opt` `$opt/share` and get this merged.

Edit: I would not oppose looking for the compat tool manifest in `$out/share/compatibilitytools.d` as a part of the steam module option, but that is outside this PR's scope. If we get this with a reasonable structure, I'd be happy to create another PR that changes the default lookup path for compatibility tools.
