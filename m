From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] resumed: update to 6.0.0, add update script, fix "---version" and add version test, use finalAttrs
Date: Tue, 15 Jul 2025 15:36:44 +0000
Message-ID: <425386.rc2207868066@nixpkgs.nixlore.dev>
In-Reply-To: <425386.rc2207414833@nixpkgs.nixlore.dev>
References: <425386@nixpkgs.nixlore.dev> <425386.rc2207414833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425386#discussion_r2207868066
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resumed/package.nix b/pkgs/by-name/re/resumed/package.nix
> @@ -18,11 +21,21 @@ buildNpmPackage (finalAttrs: {
>  
>    npmDepsHash = "sha256-UElS1pEzPv0FnvMGCnqEFBi7JzE8QWRFynkAPHy35FY=";
>  
> +  postPatch = ''
> +    ${lib.getExe jq} '.version = "${finalAttrs.version}"' package.json | ${lib.getExe' moreutils "sponge"} package.json

Fine for me. I just found the `jq` snippet somewhere and it seemd to be the more ideal tool for the job.
