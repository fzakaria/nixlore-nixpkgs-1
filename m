From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.80.1 -> 0.81.1
Date: Thu, 16 May 2024 02:18:52 +0000
Message-ID: <310664.rc1602503359@nixpkgs.nixlore.dev>
In-Reply-To: <310664.rc1597792319@nixpkgs.nixlore.dev>
References: <310664@nixpkgs.nixlore.dev> <310664.rc1597792319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310664#discussion_r1602503359
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -1,144 +1,87 @@
> [...]
> +  libsndfile,
> +  makeWrapper,
> +  meson,
> +  ninja,
> +  opusfile,
> +  pkg-config,
> +  speexdsp,
> +  nix-update-script,

> I don't think we shouldn't use a tool just because it's not "in-house".

I am not prohibiting anyone of using it. Indeed it can be used as a standalone tool.

I am just not wanting to use it without understanding its dark magic in an expression I will keep maintenance.

> nix-update-script is smart enough to detect things like rev-prefix, on its own and more flexible.

Well, not to being offensive, but if the upstream developer does not treat the tool as suitable for batch usage, I would not use it as a batch tool in production. 
Who will take responsibility in case of failure?

That being said, nix-update itself respects the update script already defined by the package. It looks  like an extra point to me.

> It shouldn't matter whether it's external.

The internal tool is already present in the Nixpkgs tree, not requiring an extra download trip and reducing the dependency counting (a huge thing in the case of Python!).

Well, this is not a strong argument since no update script can run offline - but can be useful if running a batch updater.

> Every PR on Nixpkgs is reviewed by a maintainer anyway, and merged by a well trusted commiter

Famous last words...

> I would like a third opinion on this, if possible.

Since I am tired on litigating that stupid bikeshedding, do as you please.
