From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] resumed: update to 6.0.0, add update script, fix "---version" and add version test, use finalAttrs
Date: Wed, 16 Jul 2025 15:04:13 +0000
Message-ID: <425386.rc2210694057@nixpkgs.nixlore.dev>
In-Reply-To: <425386.patch.c10240429b3a@nixpkgs.nixlore.dev>
References: <425386@nixpkgs.nixlore.dev> <425386.patch.c10240429b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425386#discussion_r2210694057
X-GitHub-Login: priegger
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

This seems like a very expensive way to make the puppeteer package available, but it works. I did not find a better way (yet), but I'm also not familiar with npm packaging in nixpkgs.
