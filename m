From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] satyrographosInstallHook: init
Date: Thu, 13 Feb 2025 04:09:07 +0000
Message-ID: <372555.c2655430186@nixpkgs.nixlore.dev>
In-Reply-To: <372555@nixpkgs.nixlore.dev>
References: <372555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372555#issuecomment-2655430186
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium Can I ask you something?
I have implemented `satyrographosInstallHook` which is a tool to place SATySFi files and assets on `$out/share/satysfi`.
The SATySFi compiler only recognizes the files on `~/.satysfi/local`, but I don't think it's a good idea to place it there with `installPhase` because it loses its isolation. But then users would have to describe relocation packages and their dependencies. Which policy do you think is best? I think providing a tool like `satyrographosLinker` and linking only while in the shell environment using traps would meet the requirements.
