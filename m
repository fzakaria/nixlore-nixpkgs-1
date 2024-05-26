From: "SchnozzleCat" <SchnozzleCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Sun, 26 May 2024 11:08:15 +0000
Message-ID: <285941.c2132179780@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2132179780
X-GitHub-Login: SchnozzleCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm having some issues with the dependency generation, I just get an empty file for some reason. Running `nuget-to-nix` manually on the directory that contains the packages from the restore also returns empty, not sure what I am doing wrong.
> 
> Sorry, I do not know what you are doing wrong, does it return any errors (also you are running make-deps.nix right?)
> 
> In other news, I have been working on how to get 4.3 working with nix and am just figuring out what deps i need for the wayland support

I am running the shell script ``make-deps.sh``, which from what I can tell invokes the ``make-deps.nix`` via the passthru in ``default.nix``.

I do get the ``deps.nix`` file and the output from ``dotnet restore``, so it's definitely running, the ``deps.nix`` file is just empty at the end.

Like I said running it manually on a folder that contains packages also returns nothing. I tried using the ``nuget2nix`` [flake](https://github.com/winterqt/nuget2nix) instead, which does give me the nuget lockfile correctly, so I have no idea why the nixpkgs included ``nuget-to-nix`` is not working with the same folder structure.

Someone on discord ran into a similar issue and recommended I use ``nuget2nix`` instead, but I'd rather use the nixpkgs version if possible.
