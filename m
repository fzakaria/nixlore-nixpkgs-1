From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix Darwin build on staging-next
Date: Wed, 26 Jun 2024 12:21:07 +0000
Message-ID: <322388.rc1654707076@nixpkgs.nixlore.dev>
In-Reply-To: <322388.patch.c6e9b98725ab@nixpkgs.nixlore.dev>
References: <322388@nixpkgs.nixlore.dev> <322388.patch.c6e9b98725ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322388#discussion_r1654707076
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -266,10 +265,98 @@ in
> [...]
> +            for tool in "''${cctools[@]}"; do
> +              toolsrc="${bootstrapTools}/bin/$tool"
> +              if [ -e "$toolsrc" ]; then
> +                ln -s "$toolsrc" "$out/bin"
> +              fi
> +            done
> +
> +            # Copy only the required headers to avoid accidentally linking headers that belong to other packages,

Do we copy rather than symlink because the latter might bring more things in scope accidentally? Just stumbled over the difference between linking the tools but copying the headers.
