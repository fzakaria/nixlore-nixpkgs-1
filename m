From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Mon, 03 Jun 2024 11:19:33 +0000
Message-ID: <316862.rc1624249768@nixpkgs.nixlore.dev>
In-Reply-To: <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1624249768
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -243,6 +361,35 @@ rec {
> [...]
> +    : location of the option in the configuration as a list of strings.
> +
> +      e.g. ["boot" "loader "grub" "enable"]
> +
> +    `defs`
> +    : list of definition values and locations.
> +
> +      e.g. [ { file = "/foo.nix"; value = 1; } { file = "/bar.nix"; value = 2 } ]

This should simply refer to `mkOptionType`. That's where all the merge functions are passed to, so it's the best place to describe the type of those functions.
Implementations don't have to repeat that, because they aren't actually called by users.
