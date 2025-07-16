From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] resumed: update to 6.0.0, add update script, fix "---version" and add version test, use finalAttrs
Date: Wed, 16 Jul 2025 17:11:54 +0000
Message-ID: <425386.rc2211028257@nixpkgs.nixlore.dev>
In-Reply-To: <425386.rc2210694057@nixpkgs.nixlore.dev>
References: <425386@nixpkgs.nixlore.dev> <425386.rc2210694057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425386#discussion_r2211028257
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resumed/package.nix b/pkgs/by-name/re/resumed/package.nix
> @@ -2,20 +2,46 @@
> [...]
> -  npmDepsHash = "sha256-7Wdf8NaizgIExeX+Kc8wn5f20al0bnxRpFoPy6p40jw=";
> +  npmDepsHash = "sha256-UElS1pEzPv0FnvMGCnqEFBi7JzE8QWRFynkAPHy35FY=";
> +
> +  postPatch = ''
> +    sed -i 's/"version": ".*"/"version": "${finalAttrs.version}"/' package.json
> +  '';
> +
> +  dontNpmPrune = true;

Maybe with `PUPPETEER_SKIP_DOWNLOAD` as well.

I'm shooting in the dark here, haven't researched what those do, but they look useful.
