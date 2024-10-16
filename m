From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.10.1 -> 0.11.1
Date: Wed, 16 Oct 2024 13:40:54 +0000
Message-ID: <347725.c2416877129@nixpkgs.nixlore.dev>
In-Reply-To: <347725@nixpkgs.nixlore.dev>
References: <347725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347725#issuecomment-2416877129
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eljamm
> I don't know how separate update commits are handled by hypra/ofborg, but I think it would be better to squash them since we're essentially updating from `0.10.1` to `0.11.1`.
>
> If this was done to include diff and changelog, we can perhaps combine them in the message:

Thanks for the suggestion; I've done that in the past ([for this exact package](https://github.com/NixOS/nixpkgs/commit/bd6cce921864449860b6681fdb52df52e4a0cb45)); recently I've been [purposefully](https://github.com/NixOS/nixpkgs/pull/347364) keeping version bumps separate in order to allow users wanting to pin individual versions (when searching for specific versions using websites like [Nixhub.io](https://www.nixhub.io) or [Lazamar](https://lazamar.co.uk/nix-versions/)'s) to be able to do so without resorting to package overrides + overlays - although since "inner" commits' versions will never be the package's latest in `nixos-unstable`/`nixpkgs-unstable`/..., it will be unlikely any "intermediate" version will be present in public caches (which will cause a local build).

As for
> I don't know how separate update commits are handled by hypra/ofborg

_as far as I'm aware_, having two separate commits pushed at once vs. 1 squashed commit results roughly in the same amount of work.
(that was not the case here because this push was after the first one, but squashing + re-pushing rn would trigger yet another build, with ~the same amount of work as this one. I might be wrong, though.)

With this said, do you find this to be a blocker?
(I've searched for any official recommendations on either direction in the past, and couldn't find any; so I ended up leaning towards keeping all the versions' corresponding hashes in the history. If there's a technical reason this is not recommended, I'll squash from now on.)
