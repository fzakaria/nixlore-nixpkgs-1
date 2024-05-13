From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.80.1 -> 0.81.1
Date: Mon, 13 May 2024 06:59:14 +0000
Message-ID: <310664.rc1597966940@nixpkgs.nixlore.dev>
In-Reply-To: <310664.rc1597792319@nixpkgs.nixlore.dev>
References: <310664@nixpkgs.nixlore.dev> <310664.rc1597792319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310664#discussion_r1597966940
X-GitHub-Login: JohnRTitor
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

I don't think we shouldn't use a tool just because it's not "in-house". nix-update-script is smart enough to detect things like `rev-prefix`, on its own and more flexible. 

We already use tools like `nixpkgs-review` in nixpkgs to review PRs. It shouldn't matter whether it's external. The developer @Mic92 is well known contributor to Nixpkgs.

The disclaimer indeed has that warning, however nix-update-script is used by a lot of packages and so far I have not noticed any breakage. Every PR on Nixpkgs is reviewed by a maintainer anyway, and merged by a well trusted commiter (except for nixpkgs-merge-bot, we have that now). It's not like someone's opening a Pandora's box. 

I would like a third opinion on this, if possible.
