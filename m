From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: expected a set but found a list
Date: Fri, 03 Jan 2025 12:00:52 +0000
Message-ID: <370426.c2569117973@nixpkgs.nixlore.dev>
In-Reply-To: <370426@nixpkgs.nixlore.dev>
References: <370426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370426#issuecomment-2569117973
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if you need that line, as its based on your use cases.
Generally one uses nix-ld to run unpatched/prebuild binaries.
As you are "just" grabbing steams pkgs on the shown code, you could also just run `steam-run <binary name>`, which then also provides a fhs-env.

If a steam game wants additional libraries, that are not on the default environment, you want to add then with `programs.steam.extraLibraries`  (so something like that: https://github.com/Shawn8901/nixos-configuration/blob/c7125b1f30d081999b88be4eb66e8a67fec47085/modules/nixos/private/desktop.nix#L145 )
