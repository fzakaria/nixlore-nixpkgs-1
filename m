From: "clemenscodes" <clemenscodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad: 2025.3 fails to build
Date: Sat, 01 Mar 2025 18:17:27 +0000
Message-ID: <385996.c2692351854@nixpkgs.nixlore.dev>
In-Reply-To: <385996@nixpkgs.nixlore.dev>
References: <385996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385996#issuecomment-2692351854
X-GitHub-Login: clemenscodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > did you apply mullvad-vpn-binaries's pr?
> 
> I couldn't figure out how. I assumed that building mullvad-vpn will fetch that submodule anyway, so I should try updating it in mullvad-vpn instead. But even if I fetch the latest revisions where apisocks5 is removed, it still tries to clone the apisocks5 submodule, which is just weird.

The submodule `dist-assets/binaries` is checked out in `049d5d3bc0c86c29c20f2073460186a83c1d7094` which still contains the ref to apisocks5 and not the latest commit on main. Unfortunately I don't know how to force updates in git submodules in nix or why that old commit is being checked out when fetching submodules.
