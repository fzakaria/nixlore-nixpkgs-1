From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: configurable compression schema
Date: Sat, 17 Feb 2024 18:08:46 +0000
Message-ID: <289584.rc1493379859@nixpkgs.nixlore.dev>
In-Reply-To: <289584.patch.4b603ad9cd26@nixpkgs.nixlore.dev>
References: <289584@nixpkgs.nixlore.dev> <289584.patch.4b603ad9cd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289584#discussion_r1493379859
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -761,16 +792,27 @@ rec {
>    mergeImages = images: runCommand "merge-docker-images"

This function has fixed arguments and cannot easily be extended to take the new `compressor` argument. To work around this, I simply made it pick the compression schema used in the last image.
