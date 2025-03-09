From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tribler: 7.14.0 -> 8.2.3
Date: Sun, 09 Mar 2025 12:05:25 +0000
Message-ID: <388333.rc1986305329@nixpkgs.nixlore.dev>
In-Reply-To: <388333.patch.df3bc5326076@nixpkgs.nixlore.dev>
References: <388333@nixpkgs.nixlore.dev> <388333.patch.df3bc5326076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388333#discussion_r1986305329
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
> @@ -1,131 +1,144 @@
> [...]
> -    cp $out/build/debian/tribler/usr/share/applications/org.tribler.Tribler.desktop $out/share/applications/
> -    cp $out/build/debian/tribler/usr/share/pixmaps/tribler_big.xpm $out/share/icons/tribler.xpm
> -    mkdir -p $out/share/copyright/tribler
> -    mv $out/LICENSE $out/share/copyright/tribler
> -  '';
> +  configurePhase = ''
> +    ln -s ${./pyproject.toml} pyproject.toml
> +    ln -s ${./__main__.py} src/tribler/__main__.py

You can cp the filesinstead of linkin 

That way the tribler derivation wont have so many dependencies in its runtime closure
