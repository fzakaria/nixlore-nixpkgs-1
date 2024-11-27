From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poac: 0.5.1 -> 0.10.1
Date: Wed, 27 Nov 2024 10:46:51 +0000
Message-ID: <342790.c2503544183@nixpkgs.nixlore.dev>
In-Reply-To: <342790@nixpkgs.nixlore.dev>
References: <342790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342790#issuecomment-2503544183
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the changes.
> 
> Please change your PR to only contain one commit whose message adheres to the guidelines: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
> 
> I also have a suggestion, if it is doable: you use the leaveDotGit option of fetchFromGithub, which should really be avoided, because despite all the work it does it does there is no guarantee that the downloaded source will be deterministic. You use this option so that the executable can embed its version. The makefile presumably calls git to generate a C file with the version as a constant. If possible you should replace that by creating the file yourself in preConfigure with the nix variable `${version}` like here: https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/servers/osmocom/libasn1c/default.nix#L20-L22
> 
> Then you can remove the leaveDotGit option (and change the hash of the source).

done.Thank you very much. 
I squashed it. 
It is a bit difficult to get commit date for me.
Any suggestions?
