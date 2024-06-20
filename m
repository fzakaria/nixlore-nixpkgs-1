From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Thu, 20 Jun 2024 13:16:06 +0000
Message-ID: <318210.c2180660798@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2180660798
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I've done some additional testing. It's not much, but I still want to tell you what I've found.

> * `nix run nixpkgs#musescore`
> * `readlink $(which mscore) | source` (in `fish`) / `eval "$(readlink $(which mscore))"` (in `bash`)
> * `nix-build '<nixpkgs>' --attr musescore`, `cd` into the output directory, then do `./result/bin/mscore`
>
> all have Muse Sounds available to use. So this seems to be more of an issue with my shell environment somehow, and I honestly have no clue why this is the case, or where to start looking.

It turns out these only work with that one MuseScore instance. From that instance, if I do `Ctrl+N` or `File > New`, it will always fail to load the `libMuseSamplerCoreLib.so` dynamic library. I haven't yet figured out how to launch the new instance and have the dynamic library properly loaded. So this must be something weird about my `PATH` variables, some directory mismatch, or something else.

I've already sent my `nix-config` here, but in case you haven't taken a look, I have `nix.settings.extraOptions = "use-xdg-base-directories = true";` in it (which in turn makes `which mscore` return `/home/fdnt/.local/state/nix/profile/bin/mscore`), in case there are some hard-coded paths that don't respect this nix setting and is messing up with the dynamic library lookup. Just bringing it up since there have been some Nix packages not respecting that setting and causing issues with me in the past.
