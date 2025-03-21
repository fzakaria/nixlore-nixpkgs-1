From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redocly: 1.29.0 -> 1.34.0
Date: Fri, 21 Mar 2025 18:37:02 +0000
Message-ID: <391700.rc2008136426@nixpkgs.nixlore.dev>
In-Reply-To: <391700.patch.a987411223c4@nixpkgs.nixlore.dev>
References: <391700@nixpkgs.nixlore.dev> <391700.patch.a987411223c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391700#discussion_r2008136426
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
> @@ -1,49 +1,57 @@
> [...]
> +    cat <<EOF > $out/bin/redocly
> +    #!${lib.getBin nodejs}/bin/node
> +    // Override argv[1] to show "redocly" instead of "cli.js"
> +    process.argv[1] = 'redocly';
> +
> +    // Set environment variables directly
> +    process.env.REDOCLY_TELEMETRY = "off";
> +    process.env.REDOCLY_SUPPRESS_UPDATE_NOTICE = "true"

While I doubt anyone will want to override these, I think it's still good practice to allow users to do so.
