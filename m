From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3lock{,-color}: fails to unlock with pam_warn
Date: Wed, 11 Jun 2025 16:00:31 +0000
Message-ID: <401891.c2963378189@nixpkgs.nixlore.dev>
In-Reply-To: <401891@nixpkgs.nixlore.dev>
References: <401891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401891#issuecomment-2963378189
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like https://github.com/NixOS/nixpkgs/blob/88331c17ba434359491e8d5889cce872464052c2/nixos/modules/services/x11/window-managers/i3.nix#L61 will have people immediately run into issues that are hard to investigate if they just try to enable i3: it will "provide i3lock out of the box", but it will actually lock them out if they try to use it.

It seems that this should instead probably `lib.mkDefault`-enable programs.i3lock, instead of having it as a default value for the packages here.
At least it needs to be removed from extraPackages, so that we don't just pretend it's here but it's actually broken.
Alternatively we could set the PAM rules if i3 is enabled, but that seems less clean with regards to other options that are set by the programs.i3lock module.
