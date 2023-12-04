From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dockerTools: fix includeStorePaths when enableFakechroot
Date: Mon, 04 Dec 2023 10:01:04 +0000
Message-ID: <271976.rc1413630668@nixpkgs.nixlore.dev>
In-Reply-To: <271976.patch.8353fad13da8@nixpkgs.nixlore.dev>
References: <271976@nixpkgs.nixlore.dev> <271976.patch.8353fad13da8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271976#discussion_r1413630668
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -922,6 +922,7 @@ rec {
>                    --sort name \
>                    --exclude=./proc \
>                    --exclude=./sys \
> +                  ${optionalString (!includeStorePaths) "--exclude=.${builtins.storeDir}"} \

Store paths should under no circumstance be added to the customization layer. That's what the other layers are for.

```suggestion
                  --exclude=.${builtins.storeDir} \
```
