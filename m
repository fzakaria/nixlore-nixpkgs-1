From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redocly: 1.29.0 -> 1.34.0
Date: Fri, 21 Mar 2025 08:06:01 +0000
Message-ID: <391700.rc2007049885@nixpkgs.nixlore.dev>
In-Reply-To: <391700.rc2006995420@nixpkgs.nixlore.dev>
References: <391700@nixpkgs.nixlore.dev> <391700.rc2006995420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391700#discussion_r2007049885
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
> @@ -29,13 +30,23 @@ buildNpmPackage rec {
> [...]
> +    EOF
> +    chmod +x $out/bin/redocly
> +
> +    # Add telemetry and update notice flags
> +    wrapProgram $out/bin/redocly \
>        --set-default REDOCLY_TELEMETRY off \
>        --set-default REDOCLY_SUPPRESS_UPDATE_NOTICE true
>    '';

thanks for this. I hadn't considered the nodejs wrapper. Let me look at it
