From: "squarepear" <squarepear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit_4: init at 4.2.2
Date: Sun, 09 Jun 2024 13:17:16 +0000
Message-ID: <291040.c2156603639@nixpkgs.nixlore.dev>
In-Reply-To: <291040@nixpkgs.nixlore.dev>
References: <291040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291040#issuecomment-2156603639
X-GitHub-Login: squarepear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, this seemed to break my system upgrade, on unstable-small, even though i don't use godot...
> 
> it spits out on the upgrade:
> 
> ```
>          at /nix/store/ab6iajix47qdm2v098dcdaqis6094300-source/pkgs/top-level/aliases.nix:38:20:
> 
>            37|   # Make sure that we are not shadowing something from all-packages.nix.
>            38|   checkInPkgs = n: alias:
>              |                    ^
>            39|     if builtins.hasAttr n super
> 
>        error: gdtoolkit has been renamed to gdtoolkit_3 to distinguish from version 4
> ```
> 
> this host is a media server, running jellyfin, radarr, deluge... nothing with godot or games, or game dev... not even a gui.
> 
> here is the config: [Thiago-Assis-T/.nixos](https://github.com/Thiago-Assis-T/.nixos) and the hostname is `ThiagoServer`, i tried show trace and mentioned the issue on [discourse](https://discourse.nixos.org/t/package-name-changed-gdtoolkit-gdtoolkit-3-but-i-dont-use-that-package-directly-and-was-unable-to-identify-what-it-is-a-dep-of/46761)

That's very strange. I have a bit of time this morning, I'll look into it and see if I can find anything!

My first complete guess would be something like nvim or similar using it as a formatter, but it doesn't make much sense that you would have the gdtoolkit formatter in your config.
