From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Fri, 29 May 2026 11:28:03 +0000
Message-ID: <347605.c4574387301@nixpkgs.nixlore.dev>
In-Reply-To: <347605@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#issuecomment-4574387301
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Flatpak's next stable version (1.18, it was introduced in Flatpak 1.17.0 but odd versions are considered unstable) will introduce `flatpak preinstall` command ([man page](https://man7.org/linux/man-pages/man1/flatpak-preinstall.1.html), [PR](https://github.com/flatpak/flatpak/pull/611)).
> 
> This will make this way simpler, since we can use Nix to simply drop the files under `/etc/flatpak/preinstall.d/` and `/etc/flatpak/remotes.d/` and make the script simply call `flatpak preinstall`, which will install the packages and also keep track and removes previously "managed" packages that has been removed, which from what I can see this implementation currently doesn't do (`nix-flatpak` does by keeping a state file of the last managed install).
> 
> I think it'll be way cleaner and better than this current implementation and what `nix-flatpak` does, and will make this more complete =)
> 
> I don't know what's Flatpak's release schedule, but according to a collaborator in a comment, [1.18 is planned be released "very soon"](https://github.com/flatpak/flatpak/pull/6649#issuecomment-4435978835), so it may be worthy giving this new way I try instead. I'm interested in implementing that, if agreed that it would be a better way.
> 
> Let me know your opinions! 😄



> Flatpak's next stable version (1.18, it was introduced in Flatpak 1.17.0 but odd versions are considered unstable) will introduce `flatpak preinstall` command ([man page](https://man7.org/linux/man-pages/man1/flatpak-preinstall.1.html), [PR](https://github.com/flatpak/flatpak/pull/611)).
> 
> This will make this way simpler, since we can use Nix to simply drop the files under `/etc/flatpak/preinstall.d/` and `/etc/flatpak/remotes.d/` and make the script simply call `flatpak preinstall`, which will install the packages and also keep track and removes previously "managed" packages that has been removed, which from what I can see this implementation currently doesn't do (`nix-flatpak` does by keeping a state file of the last managed install).
> 
> I think it'll be way cleaner and better than this current implementation and what `nix-flatpak` does, and will make this more complete =)
> 
> I don't know what's Flatpak's release schedule, but according to a collaborator in a comment, [1.18 is planned be released "very soon"](https://github.com/flatpak/flatpak/pull/6649#issuecomment-4435978835), so it may be worthy giving this new way I try instead. I'm interested in implementing that, if agreed that it would be a better way.
> 
> Let me know your opinions! 😄

Thanks, that sounds pretty cool.

I agree that using Flatpak’s own `preinstall` support would probably be cleaner long-term.

I don’t mind you working on it at all, and if anyone else is interested, feel free to work on it too :)
