From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nautilus-typeahead: init at 46.2
Date: Mon, 16 Sep 2024 17:27:31 +0000
Message-ID: <335779.rc1761567896@nixpkgs.nixlore.dev>
In-Reply-To: <335779.rc1761087109@nixpkgs.nixlore.dev>
References: <335779@nixpkgs.nixlore.dev> <335779.rc1761087109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335779#discussion_r1761567896
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus-typeahead/patch.nix b/pkgs/by-name/na/nautilus-typeahead/patch.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +    cd nautilus
> +    git fetch origin "${finalAttrs.rev}"
> +    git remote add upstream \
> +      https://gitlab.gnome.org/GNOME/nautilus.git
> +
> +    git fetch --filter=blob:none --tags upstream
> +    git format-patch "${nautilus.version}".."${finalAttrs.rev}" --output="$out"

> This is a very dirty way of doing this.

I understand that this is far from ideal. The reason is, unlike github, AFAIK gitlab cannot generate a `.patch` or `.diff` file which we can `fetchpatch`. That is the reason for doing this manually in `patch.nix`.

> I do not want to maintain this and each Nautilus bump will break it.

Yes I understand. I have stated in the PR,

> As an unofficial package, `nautilus-typeahead` is obviously prone to breakages due to upstream API changes. I have hence set myself as the sole maintainer of this package. In particular, gnome and nautilus maintainers need not be responsible for possible (likely) future breakages of this package. However, due to its popularity, I do believe it would be nice to have it in nixpkgs.

Moreover, I am fine for this PR to be closed if it proves to be a maintenance burden. Simply leaving this in the nixpkgs closed PR list may help others who want the functionality like me.
