From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix nvidia container toolkit docker contamination
Date: Wed, 31 Jul 2024 08:34:51 +0000
Message-ID: <331071.rc1698120477@nixpkgs.nixlore.dev>
In-Reply-To: <331071.patch.058e8f5ef11c@nixpkgs.nixlore.dev>
References: <331071@nixpkgs.nixlore.dev> <331071.patch.058e8f5ef11c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331071#discussion_r1698120477
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23170,7 +23170,6 @@ with pkgs;
>        { };
>    inherit (nvidiaCtkPackages)
>      nvidia-docker
> -    nvidia-podman

This removes the top-level attribute for `nvidia-podman`. I guess we want to deprecate it instead, but did want to take the opportunity to clean up unneeded stuff in case it's possible.
