From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo nixos-rebuild list-generations` fails with exit code 141
Date: Sat, 10 Aug 2024 20:30:22 +0000
Message-ID: <333734.c2282269995@nixpkgs.nixlore.dev>
In-Reply-To: <333734@nixpkgs.nixlore.dev>
References: <333734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333734#issuecomment-2282269995
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good find! I have to confess I usually only use it without sudo, but I am pretty sure that it worked before... 🤔 
Nevertheless - the issue is with https://github.com/NixOS/nixpkgs/blob/bef98989a27429e1cb9e3d9c25701ba2da742af2/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L733

Diving a bit deeper: $PAGER seems to be defined, but empty, and since I went with `${PAGER:cat}` which only sets cat as default if the variable is undefined (no matter the value) instead of `${PAGER:-cat}` (which also sets cat if the value of the variable is non empty), there is no command to pipe into.

The reason why I added the piping into the pager in the first place is that maybe people have many generations and if they are interested in the first one, it is annoying to scroll up...
Having said that: personally I do not really like it, since you either have everything on one screen anyways and you need to leave less after looking at the results or you can use the scroll back buffer.

So I would tend to vote to remove the line completely. Alternatively we could add the minus sign or try to figure out why the variable is set, but empty 🙃
