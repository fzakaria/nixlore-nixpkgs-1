From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {segger-jlink,nrfconnect,nrf-command-line-tools}: drop
Date: Tue, 05 Nov 2024 20:29:07 +0000
Message-ID: <353880.c2458095113@nixpkgs.nixlore.dev>
In-Reply-To: <353880@nixpkgs.nixlore.dev>
References: <353880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353880#issuecomment-2458095113
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thanks for bringing this up. Sorry about all the surprise backlash :sweat_smile: 

I'm also a bit conflicted about dropping these packages. While it is using QT4 with ugly CVEs, I do believe we are doing an okay enough job at both warning the user about the potential risks and at maintaining the package. This piece of software is probably used by tens of thousands of developers every day at this point, even more so in CI. Removing it would lose a significant selling point of nixpkgs/NixOS for the entirety of the embedded ecosystem. A lot of people depend on this being available to get their work done, and NixOS would be a no-go if the package is not available. With the added complexity and discoverability issues that comes with out-of-tree packaging, not to mention having to trust the owner of the repo, I think it would be a dealbreaker for many new people that are still just considering NixOS.

I'm happy to make the warnings even more severe and annoying for both for users and nixpkgs developers. Maybe also make a big capital comment telling people not to go include QT4 packages for any reason, and note why it's a special exception. But I do not think the lessened security risk and maintenance cost that comes with the removal outweighs the amount of people who use this package on a daily basis.

> > letting maintenance of them falling to the people wanting to do the work
>
> In an ideal world, that’d be how it works. In practice, however, any package unavoidably places burdens upon the Nixpkgs maintainers

I realize maintenance isn't as easy as "if the people in the maintainer list upgrades it every once in a while, it should be fine!", but the package currently has enough maintainers that at least one of us should be able to address any concerns in PRs that might affect the package. The ownership issue is prevalent in the entirety of nixpkgs, and I don't think it's fair to drop the package on this basis. The package is not particularly more expensive in terms of maintenance cost compared to any other package, especially with active maintainers.

> > Also, re: headless versions - even the core JLinkExe needs QT4 to display a license prompt window.
>
> The segger-jlink-headless package doesn’t depend on Qt at all; are you saying it’s currently broken?

`JLinkExe`, also known as J-Link Commander, is an interactive CLI program only meant for interactive use. It is not part of `segger-jlink-headless`, which was split off only so we can link against `libjlinkarm.so` more easily. Even if the QT-dependent variant is removed, this should still be fine (i.e. nrfconnect and nrf-command-line-tools shouldn't need to be removed).

> [...] I think that it does not meet our standards for inclusion.

> [...] doesn’t meet Nixpkgs standards for whatever reason.

Do you mind if I ask about this? When the package was re-added I was under the impression that the package fully met nixpkgs standards just by being properly marked as insecure and proprietary. If we are to disallow insecure software to exist within the tree, I really think it should be added to https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package or somewhere else visible. Possibly even remove the possibility of marking a package as insecure in favor of dropping it, to ensure no more people make the same misunderstanding.

> I like NixOS, but this is exactly the sort of thing that pushes me away from it.

Please don't use such an inflammatory tone. Discussion is not sustainable with strong negative emotions.
