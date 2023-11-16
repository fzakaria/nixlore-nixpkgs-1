From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] papirus-icon-theme: 20230901 -> 20231101
Date: Thu, 16 Nov 2023 20:17:11 +0000
Message-ID: <264845.c1815249910@nixpkgs.nixlore.dev>
In-Reply-To: <264845@nixpkgs.nixlore.dev>
References: <264845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264845#issuecomment-1815249910
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The update itself looks good to me. The release notes advise splitting the icons into two separate packages if the distro packages the Pantheon desktop (as NixOS does):
> 
> > **For package maintainers**
> > The default behavior didn't change. The Makefile still installs all the available icon themes. But we recommend two options to deal with ePapirus and ePapirus-Dark themes:
> > 
> > 1. If your distro supports [Pantheon Desktop](https://en.wikipedia.org/wiki/Elementary_OS#Pantheon_desktop_environment) please split the package to `papirus-icon-theme` (Papirus, Papirus-Dark, Papirus-Light), and  `epapirus-icon-theme` (ePapirus, ePapirus-Dark).  epapirus-icon-theme should have `papirus-icon-theme` as dependency. See example for [deb package](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme/commit/635c7bc416edd41b028a328df61ffae4cf053a7c).
> > 2. If your distro does **NOT** support [Pantheon Desktop](https://en.wikipedia.org/wiki/Elementary_OS#Pantheon_desktop_environment), please exclude ePapirus and ePapirus-Dark from `papirus-icon-theme` package using EXCLUDE notation: `make EXCLUDE="ePapirus ePapirus-Dark" install`.
> > 
> > This saves up to 17309 inodes and up to 72MB of disk space for your users.

There is another alternative: add an optional argument `withElementary` (default: false) to the package to decide whether to install or not the elementary set of papirus icons, and add a new entry `epapirus-icon-theme` in `all-packages.nix` with this argument enabled. It is simpler (because we would still have only one simple package to maintain) and it would work well, in my opinion.

@kilianar  What do you think?
