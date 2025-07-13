From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild(-ng): --upgrade doesn't respect --sudo/--use-remote-sudo
Date: Sun, 13 Jul 2025 10:13:00 +0000
Message-ID: <424749.c3066866538@nixpkgs.nixlore.dev>
In-Reply-To: <424749@nixpkgs.nixlore.dev>
References: <424749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424749#issuecomment-3066866538
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is not only `--upgrade`, but pretty much everything when using channels needs to be run with `sudo`. For example, when we run `nix-build <nixpkgs/nixos> --attr config.system.build.toplevel` to build the system derivation, this also needs to run as `sudo` otherwise we will get the wrong channel. Even worse though is the remote cases that I have no idea what to do.

I think this is a pretty good example why channels are bad and confusing.

Right now, I think my recommendation will be to run `sudo nixos-rebuild` instead of channel based systems.
