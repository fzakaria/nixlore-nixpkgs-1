From: "r-k-b" <r-k-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dockerTools: fix includeStorePaths when enableFakechroot
Date: Mon, 04 Dec 2023 10:49:35 +0000
Message-ID: <271976.rc1413693778@nixpkgs.nixlore.dev>
In-Reply-To: <271976.rc1413630668@nixpkgs.nixlore.dev>
References: <271976@nixpkgs.nixlore.dev> <271976.rc1413630668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271976#discussion_r1413693778
X-GitHub-Login: r-k-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -922,6 +922,7 @@ rec {
>                    --sort name \
>                    --exclude=./proc \
>                    --exclude=./sys \
> +                  ${optionalString (!includeStorePaths) "--exclude=.${builtins.storeDir}"} \

Thanks for the tip! I've amended my commit to: ~~f09b8484b3604beeaafae15c4e3d1170175da126~~ 9be14e2f323c56c57e4fb034dd73720358370b84

About the nixos tests, I'm new to them; I'll try to add them this week.
