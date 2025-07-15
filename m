From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] resumed: update to 6.0.0, add update script, fix "---version" and add version test, use finalAttrs
Date: Tue, 15 Jul 2025 13:00:42 +0000
Message-ID: <425386.rc2207414833@nixpkgs.nixlore.dev>
In-Reply-To: <425386.patch.c10240429b3a@nixpkgs.nixlore.dev>
References: <425386@nixpkgs.nixlore.dev> <425386.patch.c10240429b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425386#discussion_r2207414833
X-GitHub-Login: ambroisie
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

Meh, why not just do a violent `sed` substitution? If someone uses `"` in `version`, they can fix it in their override.

```suggestion
    sed -i 's/"version": ".*"/"version": "${finalAttrs.version}"/' package.json
```
