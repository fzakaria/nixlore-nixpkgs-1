From: "andar1an" <andar1an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] update etcher version - will update to electron v25
Date: Fri, 15 Dec 2023 15:48:42 +0000
Message-ID: <274476.c1858092194@nixpkgs.nixlore.dev>
In-Reply-To: <274476@nixpkgs.nixlore.dev>
References: <274476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274476#issuecomment-1858092194
X-GitHub-Login: andar1an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems when I comment out the permittedInsecurePackages config, that it is still referencing electron-19.1.9 when the subsequent error occurs. 

I ran this command: `sudo nixos-rebuild switch -I nixpkgs=/home/stephen/Repos/github/nixpkgs --flake /home/stephen/Repos/gitlab/flakes/machines#tor-dev-01`

I imagine that a flake inputs override the -I flag, so I can try updating input to a local path.

Update: I think I need to update the electron dependency version somehow in the PR. Local path works in flake, but still reverences v19.1.9. Looking into now, but I don't see how the dependency version  is determined yet in etcher default.nix. I do see electron passed in as input though, so will trace.
