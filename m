From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prismlauncher: 8.3 -> 8.4; refactor
Date: Sun, 23 Jun 2024 18:41:03 +0000
Message-ID: <321851.rc1650161004@nixpkgs.nixlore.dev>
In-Reply-To: <321851.rc1649877064@nixpkgs.nixlore.dev>
References: <321851@nixpkgs.nixlore.dev> <321851.rc1649877064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321851#discussion_r1650161004
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
> @@ -4,12 +4,11 @@
> [...]
> -, Cocoa
> +, darwin
>  , ninja
>  , jdk17
>  , zlib
> -, qtbase
> -, quazip
> +, kdePackages

it can be, but shouldn't. we're currently in the process of deprecating distribution of builds against qt 5 in distros where possible (and reasonable ofc) upstream, up until it's eventual removal

if users *really* want to use qt 5 still for whatever reason, i think using the standard override interface here would suffice
