From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 02:51:53 +0000
Message-ID: <361573.rc1868645532@nixpkgs.nixlore.dev>
In-Reply-To: <361573.rc1868472005@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev> <361573.rc1868472005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#discussion_r1868645532
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
> @@ -133,3 +133,8 @@ This section was moved to the [Nixpkgs manual](https://nixos.org/nixpkgs/manual#
>  It's a common issue that the latest stable version of ZFS doesn't support the latest
>  available Linux kernel. It is recommended to use the latest available LTS that's compatible
>  with ZFS. Usually this is the default kernel provided by nixpkgs (i.e. `pkgs.linuxPackages`).
> +
> +:::{.note}
> +Using non-LTS releases with ZFS is *not supported* because it is likely to break.

> this line makes me think that using ZFS with a non-LTS kernel could cause crashes or data corruption on NixOS

Right, now I get it. Yes, that's indeed not the intention but I also didn't want to re-iterate the entire eval warning here.

We should find a wording that captures the kind of breakage that is to be expected here.

> My question is: what does this statement add that isn’t already said in the previous paragraph plus the new eval warning (plus the NixOS wiki)?

Nothing. I only added it to the manual for completeness' sake.

While the Wiki is sort of official now, I feel like the manual is the more appropriate place to say "this is how it is" whereas the Wiki is more of a "this is how you do x"/"this is how you work with x".

> Have there been a lot of issues getting opened? If so, I haven’t seen too many. More so that folks are confused, rather than demanding that it works.

Preventing said confusion pre-emptively is the one and only purpose.
