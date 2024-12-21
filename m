From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {wrapGAppsHook, patchShebangs}: fix issues with set -u
Date: Sat, 21 Dec 2024 10:35:44 +0000
Message-ID: <366553.rc1894599609@nixpkgs.nixlore.dev>
In-Reply-To: <366553.patch.251256cbba46@nixpkgs.nixlore.dev>
References: <366553@nixpkgs.nixlore.dev> <366553.patch.251256cbba46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366553#discussion_r1894599609
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -118,7 +118,7 @@ patchShebangs() {
>          newInterpreterLine="$newPath $args"
>          newInterpreterLine=${newInterpreterLine%${newInterpreterLine##*[![:space:]]}}
>  
> -        if [[ -n "$oldPath" && ( "$update" == true || "${oldPath:0:${#NIX_STORE}}" != "$NIX_STORE" ) ]]; then
> +        if [[ -n "$oldPath" && ( "${update:-}" == true || "${oldPath:0:${#NIX_STORE}}" != "$NIX_STORE" ) ]]; then

Instead of adding a fallback here, how about initializing the variable further up with false or an empty string?

```
local update=false
```
