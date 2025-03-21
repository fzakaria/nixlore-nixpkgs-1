From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redocly: 1.29.0 -> 1.34.0
Date: Fri, 21 Mar 2025 07:21:01 +0000
Message-ID: <391700.rc2006995420@nixpkgs.nixlore.dev>
In-Reply-To: <391700.patch.a987411223c4@nixpkgs.nixlore.dev>
References: <391700@nixpkgs.nixlore.dev> <391700.patch.a987411223c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391700#discussion_r2006995420
X-GitHub-Login: szlend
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

If we already have a custom nodejs wrapper script, then we might as well move this functionality too.

Something like this should work right?

```
process.env.REDOCLY_TELEMETRY = process.env.REDOCLY_TELEMETRY || "off";
process.env.REDOCLY_SUPPRESS_UPDATE_NOTICE = process.env.REDOCLY_SUPPRESS_UPDATE_NOTICE || "true ";
```

Then remove the `makeWrapper` dependency entirely.
