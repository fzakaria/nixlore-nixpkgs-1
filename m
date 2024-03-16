From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proton-ge-bin: init at 9-1, nixos/steam: use steamcompattool output for extraCompatPackages
Date: Sat, 16 Mar 2024 10:41:43 +0000
Message-ID: <296009.rc1527150311@nixpkgs.nixlore.dev>
In-Reply-To: <296009.rc1526780204@nixpkgs.nixlore.dev>
References: <296009@nixpkgs.nixlore.dev> <296009.rc1526780204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296009#discussion_r1527150311
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  buildCommand = ''
> +    runHook preBuild
> +
> +    # Provide an error message when adding it to an env
> +    echo "${finalAttrs.pname} should not be installed into environments. Please use programs.steam.extraCompatPackages." > $out
> +
> +    ln -s $src $steamcompattool

> and as second question (related to [#295785 (comment)](https://github.com/NixOS/nixpkgs/pull/295785#discussion_r1524227440)):
> 
> > We could symlink that to $out/share/steam/compatibilitytools.d/$name/ too now that I think about it.
> 
> I assume that you dropped that idea, correct? (fine for me, just that i did not overlook something)

We could but I don't really see the point for NixOS purposes tbh.

We'd add `/run/current-system/sw/share/compatibilitytools.d/` to the extra compat paths by default and users would be able to add compat tools to the system-wide enironment.

That'd mostly be there fore users who cling to FHS-isms such as installing software that only one component actually needs into a global path. Making the global env fail to build when doing that simply makes it impossible to be in such a situation; forcing users to utilise the appropriate option.

The only unknown here is non-NixOS purposes where I could see that being useful. I'd say we cross that bridge when we get there and an actual user of that concept needs it.
