From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Command `librewolf` launch tor-browser instead when another `tor-browser --allow-remote` instance exist
Date: Tue, 03 Dec 2024 14:14:52 +0000
Message-ID: <354033.c2514685065@nixpkgs.nixlore.dev>
In-Reply-To: <354033@nixpkgs.nixlore.dev>
References: <354033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354033#issuecomment-2514685065
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like an upstream issue. Was supposedly fixed in 13.0, but has a bug report in 14.0 as well. https://gitlab.torproject.org/tpo/applications/tor-browser/-/issues/42041 https://gitlab.torproject.org/tpo/applications/tor-browser/-/issues/43242

Yes I noticed the bug report but it doesn't explain why it only affect `librewolf` but not `librewolf-unwrapped` and `firefox` on my NixOS machine.

Before upgrading to nixos-24.11, I use unstable branch of tor-browser and nixos-24.05 branch of librewolf to prevent this problem appear (with unknown reason, because I use latest tor-browser 14.0.X).
But after the upgrade, this problem come back again.

Now the temporary fix for me is to use `librewolf-unwrapped` and maunally create `$HOME/.local/share/applications/librewolf.desktop` file to make it appear in application launcher.
