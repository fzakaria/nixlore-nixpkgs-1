From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nautilus-typeahead: init at 46.2
Date: Mon, 16 Sep 2024 13:12:16 +0000
Message-ID: <335779.rc1761121979@nixpkgs.nixlore.dev>
In-Reply-To: <335779.rc1761087109@nixpkgs.nixlore.dev>
References: <335779@nixpkgs.nixlore.dev> <335779.rc1761087109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335779#discussion_r1761121979
X-GitHub-Login: jtojnar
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

I do not want to maintain this and each Nautilus bump will break it.
