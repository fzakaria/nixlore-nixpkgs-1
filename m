From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Wed, 02 Apr 2025 13:50:01 +0000
Message-ID: <395109.rc2024873697@nixpkgs.nixlore.dev>
In-Reply-To: <395109.rc2024378340@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev> <395109.rc2024378340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#discussion_r2024873697
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnsprcy/package.nix b/pkgs/by-name/cn/cnsprcy/package.nix
> @@ -5,19 +5,29 @@
> [...]
> +  cargoLock = {
> +    # upstream no longer includes the lockfile
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';

> I've been speaking some more with the upstream author (they've followed this PR a little), and they might be able to push another minor version bump to resolve this needing patch.

That's awesome, thanks!

> Of course, happy to merge this now with the patch, and update later alongside upstream.

Yeah, we don't have to wait for the upstream release, but if it comes out before we merge this than we can just use that, instead.
