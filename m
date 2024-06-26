From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Development shell with a pinned nixfmt
Date: Wed, 26 Jun 2024 14:14:33 +0000
Message-ID: <322512.rc1654957940@nixpkgs.nixlore.dev>
In-Reply-To: <322512.rc1654854426@nixpkgs.nixlore.dev>
References: <322512@nixpkgs.nixlore.dev> <322512.rc1654854426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512#discussion_r1654957940
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -0,0 +1,29 @@
> +# A shell to get tooling for Nixpkgs development
> +#
> +# Note: We intentionally don't use Flakes here,
> +# because it would require copying all of Nixpkgs every time the shell is refreshed.

Yeah, running `nix develop` will copy the entire tree into the store, and when you change _any_ file in Nixpkgs and run `nix develop` again, it creates another copy.

This might work on smaller repos, but with Nixpkgs, these copies are like 500MB each.

I improved the wording a bit: https://github.com/NixOS/nixpkgs/blob/58f98e4b1bc487a519b0f57e9723eb2ce223c229/shell.nix#L3-L6
