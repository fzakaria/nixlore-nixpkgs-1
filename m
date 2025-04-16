From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Wed, 16 Apr 2025 10:08:19 +0000
Message-ID: <394028.c2809080405@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#issuecomment-2809080405
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fear that you are underestimating the complexity of a change like this.

Perhaps but looking at previous PRs and Issues (changes get merged and reverted again and again which is super confusing and unclear - The last change I believe was made by you simply because the module was offering a package option which is what everyone wants I believe but eventually get reverted and it's unclear *why*) relating to enable the Chromium browser (and it's alternatives), we are going to have to implement that at some point right? So I say why not now?

> Please take a look at the scope of the home-manager module at https://github.com/nix-community/home-manager/blob/master/modules/programs/chromium.nix. It has various options that operate inside the user's local ~/.config/chromium directory, the NixOS module should never interact with that.

I hope I'm not being mean or anything but I don't understand the point of Home Manager (and all the other helpers that exist) and I don't use flakes for system configuration at all so I can't tell if I understand those options.

Yes, Home Manager might have several options to configure chromium that operate in the user's home but so does firefox, right? Do the Nix module ([`programs.firefox`](https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=programs.firefox)) **only** provide Firefox policies? No, because it seems reasonable to add Browser-specific options. And in future they will be adding every other browser to their flake modules (or whatever/however they offer those modules/options) but this is pointless because we're not working with user's home at all.

> Some other customizations are however only available through a policy contained in /etc, as such not in scope of the home-manager module either.

Indeed, and that is exactly why I'm suggesting these changes to the module :D

> Enforcing a package to be set in the NixOS module for policies to work breaks these setups. It needs to be possible to set policies without putting a package in the system closure. Users shouldn't need to do tricks to not have a chromium package in their system and possible another, customized chromium package in their home closure.

Right, if we go this way then we should completely remove the [`programs.firefox`](https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=programs.firefox), why you might ask, Well, Because the helpers provide it already! :D

> A release entry is good to convey changes, however users should be informed about breaking changes affecting their configuration at evaluation time. Assertions and warnings are the right tool to change the behavior of options here.

I believe assertions and warnings are doable (or something similar) although I'll need some help implementing alongside current changes.

In the end, I believe we should work on how we can make NixOS (and it's internal modules, services, etc) better instead of relying on helpers because there are extra steps that users need to take in order to maintain compatibility along with enabling whatever the helper requires, that is if we're going to support something then either we should support/implement it fully or don't support/implement it at all. :D

New-comers, like me (and/or the users who are just getting started with NixOS) are going to find it complex (possibly unclear as to why even enable/setup them, they might think, is NixOS itself isn't enough?) enabling helpers, and eventually, they will end up complicating their setup which will be troublesome for both the user and us and it might make them think if Nix (and NixOS) is really worth going through all that trouble :(
