From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dockerTools: fix includeStorePaths when enableFakechroot
Date: Tue, 05 Dec 2023 15:17:32 +0000
Message-ID: <271976.rc1415792820@nixpkgs.nixlore.dev>
In-Reply-To: <271976.patch.8353fad13da8@nixpkgs.nixlore.dev>
References: <271976@nixpkgs.nixlore.dev> <271976.patch.8353fad13da8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271976#discussion_r1415792820
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -922,6 +922,7 @@ rec {
>                    --sort name \
>                    --exclude=./proc \
>                    --exclude=./sys \
> +                  --exclude=.${builtins.storeDir} \

Removing this again doesn't fail the test.
