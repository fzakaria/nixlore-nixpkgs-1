From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Mon, 08 Jul 2024 03:05:51 +0000
Message-ID: <322573.rc1667889678@nixpkgs.nixlore.dev>
In-Reply-To: <322573.rc1667628136@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.rc1667628136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1667889678
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    cp -r packages/wrangler/node_modules $out/lib/packages/wrangler
> +    cp -r packages/wrangler/templates $out/lib/packages/wrangler
> +    cp -r packages/wrangler/templates $out/lib/packages/wrangler
> +    cp -r packages/miniflare $out/lib/packages
> +    cp -r packages/workers-tsconfig $out/lib/packages
> +    cp $wranglerScript $out/bin/wrangler
> +    chmod a+x $out/bin/wrangler
> +    substituteInPlace $out/bin/wrangler --replace-warn WRANGLER_PATH $out

what's the solution with this one? can we reference $out in wranglerScript?
