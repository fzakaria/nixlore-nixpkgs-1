From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Wed, 01 Jan 2025 02:22:30 +0000
Message-ID: <369574.rc1900309317@nixpkgs.nixlore.dev>
In-Reply-To: <369574.rc1900131002@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.rc1900131002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r1900309317
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-notification.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-notification.nix
> @@ -0,0 +1,58 @@
> [...]
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "https://dec05eba.com/snapshot/${pname}.git.${version}.tar.gz";
> +    hash = "sha256-cyM3y1MYZNEHKyiyAqYXcSwZe0tcnPNukxErm/dIo6Y=";
> +  };
> +
> +  sourceRoot = ".";

I see. I don't think that reasoning is sound though as fetchgit does indeed do a "shallow" clone (`--depth=1`) and, unless the speed is *abhorrently* slow, this doesn't really matter. Each revision needs to be fetched once by a handful of instances: 

- authors of update PRs
- reviewers of update PRs
- hydra

Most everyone else will either get the cached binary output path and doesn't need to fetch the source at all or they will fetch the cached source path from hydra.

If you really don't want `fetchgit`, you should at least use `fetchzip` instead.

cc @dec05eba
