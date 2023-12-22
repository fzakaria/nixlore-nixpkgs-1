From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Various eval fixes with `allowAliases = false`
Date: Fri, 22 Dec 2023 21:20:35 +0000
Message-ID: <276112.rc1435351233@nixpkgs.nixlore.dev>
In-Reply-To: <276112.patch.7d926d19d3d5@nixpkgs.nixlore.dev>
References: <276112@nixpkgs.nixlore.dev> <276112.patch.7d926d19d3d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276112#discussion_r1435351233
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -26,37 +26,33 @@ let
> [...]
> +  src = fetchurl {
> +    url = "https://statics.teams.cdn.office.net/production-osx/${versions.darwin}/Teams_osx.pkg";
> +    hash = hashes.darwin;
>    };
> -in
> -if stdenv.isDarwin
> -then darwin
> -else throw "Teams app for Linux has been removed as it is unmaintained by upstream. (2023-09-29)"

Is it unreasonable to still include this error message for Linux users?
