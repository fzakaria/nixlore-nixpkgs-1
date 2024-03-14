From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: init at init at 9-1
Date: Thu, 14 Mar 2024 22:22:39 +0000
Message-ID: <295785.rc1525551539@nixpkgs.nixlore.dev>
In-Reply-To: <295785.rc1524227440@nixpkgs.nixlore.dev>
References: <295785@nixpkgs.nixlore.dev> <295785.rc1524227440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295785#discussion_r1525551539
X-GitHub-Login: Atemu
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

> Are you talking about revolutionizing packaging (and starting with a totally irrelevant package) or are you talking about improving this package specifically?

I'm talking about setting a good standard for Steam compatibilitytools in Nixpkgs.

> There is no case where a user would have to add proton-ge to an environment (e.g. `environment.systemPackages`), even less so an FHS environment.

Believe me, people will attempt precisely that and be confused why it doesn't work.

> The `extraCompatModules` option (https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/steam.nix#L47C14-L47C82)
> 
> ```nix
> STEAM_EXTRA_COMPAT_TOOLS_PATHS = makeBinPath cfg.extraCompatPackages;
> ```

As @Shawn8901 mentioned, changing `extraCompatPackages` is on the table. That option has exactly 0 packages it could be used with in Nixpkgs atm. This would be the first. Changing it to fit the needs of the packages to be used in it now that we know about the reality of their packaging a little more is absolutely something I'd expect to do.

I was very busy the past few weeks/months and I didn't catch that/think about it too much and the PR was merged without me having the chance to give proper input on that topic or else I would have discussed it there.

It's not a big deal; we can still easily change it now.

> If you have a choice of default paths (that still provides an $out/bin), lets go with that. Otherwise I'd like to change `$out/opt` `$opt/share` and get this merged.

That's effectively option 1. which I'm fine with. The current form I'm not fine with; we won't be putting things other than binary executables into `bin/`.

> @Atemu is there a package that you have in mind, that does something like that? I have correctly a bit problem to wrap my head around that (tho I guess understand what you try to archive).
> I could try to prepare it then.

A precedent would be mesa's `drivers` output. Mesa provides a few non-driver libraries such as libgbm and those are in `out`. Drivers for `hardware.opengl.packages` are taken explicitly from `mesa.drivers`.

> Is assume that our fhs package wrapping is kind of doing the same that you explain (do having a base package and then around some thing that builds up the context (in our case here the compat tooling) what also is cool then, that other compat derivations could use the same code when added to build their valid compat definition

Sorry, could you reword that? I'm not sure I understand what you're trying to say but I don't think it's what I'm saying. I'll draft up a PR based on this one to show what I mean.
