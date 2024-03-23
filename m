From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.9.1 -> 0.10.1, ongoing cross fixes
Date: Sat, 23 Mar 2024 00:34:33 +0000
Message-ID: <297626.rc1536460028@nixpkgs.nixlore.dev>
In-Reply-To: <297626.patch.bbd4b0624689@nixpkgs.nixlore.dev>
References: <297626@nixpkgs.nixlore.dev> <297626.patch.bbd4b0624689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297626#discussion_r1536460028
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/binlore/default.nix b/pkgs/development/tools/analysis/binlore/default.nix
> @@ -83,7 +84,7 @@ let
>          ((i--)) || true # don't break build
>        done # || true # don't break build
>        if [[ -d "${drv}/bin" ]] || [[ -d "${drv}/lib" ]] || [[ -d "${drv}/libexec" ]]; then
> -        ${pkgsBuildBuild.yara}/bin/yara --scan-list --recursive ${lore.rules} <(printf '%s\n' ${drv}/{bin,lib,libexec}) | ${pkgsBuildBuild.yallback}/bin/yallback ${lore.yallback} "$filter"
> +        ${yara}/bin/yara --scan-list --recursive ${lore.rules} <(printf '%s\n' ${drv}/{bin,lib,libexec}) | ${yallback}/bin/yallback ${lore.yallback} "$filter"

Mainly reverting changes I made in f54875f90e7e32922e1be4599feacdd31cc8833f (which were following on the pattern from 009b9850779197dba8b7e849d303f93be307536f) because I think the need for these is better met by the change to https://github.com/NixOS/nixpkgs/pull/297626/files#diff-1a60ddba374c4b670f65d82294e2ea7449f691de7c35ed0ad43709053316fd2c elsewhere in this diff.
