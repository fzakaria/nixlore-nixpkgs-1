From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xhtml1: adopt and fixup
Date: Mon, 21 Oct 2024 14:37:27 +0000
Message-ID: <344554.rc1808954115@nixpkgs.nixlore.dev>
In-Reply-To: <344554.rc1808243901@nixpkgs.nixlore.dev>
References: <344554@nixpkgs.nixlore.dev> <344554.rc1808243901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344554#discussion_r1808954115
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xh/xhtml1/package.nix b/pkgs/by-name/xh/xhtml1/package.nix
> @@ -1,33 +1,54 @@
> [...]
> +    # Generate XML catalog
> +    ''
> +      catalog=$out/xml/dtd/xhtml1/catalog.xml
> +      xmlcatalog --noout --create $catalog
>        grep PUBLIC DTD/*.soc | while read x; do
> -          eval a=($x)
> -          xmlcatalog --noout --add public "''${a[1]}" "''${a[2]}" $cat
> +        eval a=($x)

I don't know.
I never heard about conventions for inline Bash snippets.
I use two because it is the default on Nix code. Basically by muscle memory.
