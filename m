From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nautilus-typeahead: init at 46.2
Date: Tue, 17 Sep 2024 06:26:23 +0000
Message-ID: <335779.rc1762438466@nixpkgs.nixlore.dev>
In-Reply-To: <335779.rc1761087109@nixpkgs.nixlore.dev>
References: <335779@nixpkgs.nixlore.dev> <335779.rc1761087109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335779#discussion_r1762438466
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

> Main issue I see is that the FOD is coupled to `nautilus.version` attribute. So you might not even get a build failure, you might get a FOD mismatch or a possibly incorrect patch. This kind of spooky action at a distance is confusing and cursed.
> 
> You could mitigate it by adding `assert nautilus.version == removeRev finalAttrs.version;` to `outputHash` or including `nautilus.version` in the name.

Indeed, this could be rather dangerous. I have hence decoupled the patch, and now it never refers to nixpkgs `nautilus`. Instead of `assert`ing I have added a `lib.warnIf` when there is a version mismatch. See the latest commit.
