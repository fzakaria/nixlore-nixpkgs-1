From: "r-k-b" <r-k-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dockerTools: fix includeStorePaths when enableFakechroot
Date: Tue, 05 Dec 2023 09:58:45 +0000
Message-ID: <271976.rc1415271355@nixpkgs.nixlore.dev>
In-Reply-To: <271976.rc1413630668@nixpkgs.nixlore.dev>
References: <271976@nixpkgs.nixlore.dev> <271976.rc1413630668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271976#discussion_r1415271355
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

I've added a test, and fixed my breaking typo.

Hopefully the use of `pkgs.crane` in the tests is ok, I had trouble finding a concise way of listing out the image files.
