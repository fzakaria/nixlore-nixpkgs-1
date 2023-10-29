From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added candy-icons icon package
Date: Sun, 29 Oct 2023 18:28:16 +0000
Message-ID: <264047.rc1375491278@nixpkgs.nixlore.dev>
In-Reply-To: <264047.r1703017328@nixpkgs.nixlore.dev>
References: <264047@nixpkgs.nixlore.dev> <264047.r1703017328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264047#discussion_r1375491278
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/candy-icons/default.nix b/pkgs/data/icons/candy-icons/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    ${pkgs.unzip}/bin/unzip $src -d $out/share/icons/
> +    mv $out/share/icons/candy-icons-* $out/share/icons/candy-icons
> +
> +    for theme in $out/share/icons/*; do
> +      gtk-update-icon-cache --force $theme
> +    done
> +  '';
> +}

This is going to need a `meta` block: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes.

I think you should also create a commit that adds yourself to the maintainer list, so you can be marked as package maintainer. Have a look at [some of the other closed first-time contribution prs](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+label%3A%2212.+first-time+contribution%22+is%3Aclosed+init) to see how this might look like.
