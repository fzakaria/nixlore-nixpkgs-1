From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] schroot: init at 1.6.13-5
Date: Sat, 14 Dec 2024 13:29:20 +0000
Message-ID: <351765.rc1885066241@nixpkgs.nixlore.dev>
In-Reply-To: <351765.rc1885066086@nixpkgs.nixlore.dev>
References: <351765@nixpkgs.nixlore.dev> <351765.rc1885066086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351765#discussion_r1885066241
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schroot/package.nix b/pkgs/by-name/sc/schroot/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    cd $out/etc/schroot/setup.d
> +    find * -type f | while read -r file; do
> +      mv "$file" $out/etc/schroot/setup.d.wrapped
> +      makeWrapper "$out/etc/schroot/setup.d.wrapped/$file" "$file" --set PATH ${scripts-bin-path}
> +    done
> +
> +    # Get rid of stuff that's (probably) not needed
> +    rm -vrf $out/lib $out/include

They only contain files for "sbuild" so they are probably safe to remove.
