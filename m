From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] resumed: update to 6.0.0, add update script, fix "---version" and add version test, use finalAttrs
Date: Thu, 17 Jul 2025 09:07:50 +0000
Message-ID: <425386.rc2212784057@nixpkgs.nixlore.dev>
In-Reply-To: <425386.rc2210694057@nixpkgs.nixlore.dev>
References: <425386@nixpkgs.nixlore.dev> <425386.rc2210694057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425386#discussion_r2212784057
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

Hi, thanks a lot for looking into this!

Overall there were 3 issues I fixed:
* a build issue caused by puppeteer fetching chromium during build, where `PUPPETEER_SKIP_DOWNLOAD`was the fix
* the puppeteer npm pckage was not found during `resumed export`, because it was installed but later removed again in the `npm prune` step, which is fixed by the dontNpmPrune
* chromium was not found during runtime, which was fixed by the `wrapProgram` call

So apart from a typo I just fixed and force-pushed, all seems to be fine and work correctly.
