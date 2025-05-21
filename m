From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Wed, 21 May 2025 07:42:08 +0000
Message-ID: <384974.c2896934327@nixpkgs.nixlore.dev>
In-Reply-To: <384974@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#issuecomment-2896934327
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You didn't look very hard at all. It clearly is a Servarr built item as noted in the build source.

This is certainly _one_ tone of voice somebody might choose for open source collaboration! 😂

But thanks for the link. I had looked in the Radarr org's repos.

The linked repo appears to be a 2 year-old snapshot of the upstream `ffmpeg` repo, with no local changes, just that it's the currently-tested version. That's worth something, of course, with the trade-off that the outdated version may lack newer security or hardware compatibility fixes.

Aside from the ffprobe version compatibility question, it appears you're concerned that by building these servarr programs with their own declared dependencies and a standard .NET build chain, we might end up with executables that work differently from the ones that an upstream developer has built and released directly. This concern shouldn't really be a significant one, and in fact I'd think it helpful to have other people reproducing the build process. In nixpkgs, additionally, building from source also easily enables nix users to get a build environment for a package so that they can contribute to its upstream source.

Anyway, one approach here – which is what we do elsewhere in nixpkgs – would be to provide both `radarr`/`sonarr` and `radarr-bin`/`sonarr-bin` packages, where the former would be built from source and the latter would be the pre-built upstream packages (rewritten as usual to fix up executables for Nix). This way at least, if there were support issues, the user could be asked to test with `radarr-bin`.

Personally, given the _apparent_ success of building from source for `sonarr` and the small NixOS installed base, I would prefer to just merge a PR like this one, and not have a greater number of packages that all require maintenance. If there were ever ffprobe issues with these source builds, it would be easy to build a `servarr-ffmpeg` package using the `Servarr/Ffmpeg` repo's old source.

I am only one of the maintainers, though, and it's certainly true that it's more fiddly to maintain source builds than binary builds. What do you think, @edwtjo and @tie?
