From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Fri, 22 Nov 2024 08:13:49 +0000
Message-ID: <357946.rc1853450459@nixpkgs.nixlore.dev>
In-Reply-To: <357946.r2453595579@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.r2453595579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1853450459
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phase/update.sh b/pkgs/development/tools/phase/update.sh
> @@ -0,0 +1,49 @@
> [...]
> +    echo ", \"$arch_name\": \"$srihash\"" >> "$SRIFILE"
> +done
> +echo "}" >> "$SRIFILE"
> +
> +# Set the version in default.nix
> +sed -i \
> +  '0,/version\s*=\s*".*";/s//version = "'"$VERSION"'";/' \
> +  "$NIXCONFIG"

There's already a script in Nixpkgs called `update-source-version` that does this exact thing.
