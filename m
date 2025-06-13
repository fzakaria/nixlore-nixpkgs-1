From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: Add passthru.updateScript
Date: Fri, 13 Jun 2025 04:43:31 +0000
Message-ID: <416072.c2969014778@nixpkgs.nixlore.dev>
In-Reply-To: <416072@nixpkgs.nixlore.dev>
References: <416072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416072#issuecomment-2969014778
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updater doesn't seem to work for me and package supported platforms looks like it got messed up.
> 

Fixed two bugs.
1) `x86-64` is cpu's arch but `x86_64` is cpu's name.
2) Given we have a small set of plats, convert `meta.platforms` to a list of literals. 


> EDIT: looks like i can invoke it from `nix-shell maintainers/scripts/update.nix --argstr package _1password-gui --argstr commit true --argstr skip-prompt true` but not the normal way i always do updates with `nix-update --commit -u $1`.. weird.

Looks like I wrongly assumed both nix-update and r-ryantm's nixpkgs-update used update.nix script as the _launcher_, after reading https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#how-are-update-scripts-executed

Reliance on attr_path being passed to the script (in this case via the env var UPDATE_NIX_ATTR_PATH) allows the updater to
1) check only the relevant release channel, i.e `_1password-gui -> stable`, `_1password-gui-beta -> beta`.
2) give the updater the opportunity to create separate commits if both channels are found to be updated.

This is the time I attempted to write an updateScript. I'm amenable to the opinions and preferences of my co-maintainers. So, you tell me how we should proceed :)
