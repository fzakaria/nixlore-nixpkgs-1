From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkpointBuildTools: mkCheckpointedBuild -> mkCheckpointBuild
Date: Mon, 08 Jan 2024 15:36:19 +0000
Message-ID: <279487.rc1444843685@nixpkgs.nixlore.dev>
In-Reply-To: <279487.rc1444447344@nixpkgs.nixlore.dev>
References: <279487@nixpkgs.nixlore.dev> <279487.rc1444447344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279487#discussion_r1444843685
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/checkpoint-build.nix b/pkgs/build-support/checkpoint-build.nix
> @@ -44,26 +48,31 @@ rec {
> [...]
> +      patch -p 1 -i "$sourceDifferencePatchFile"
> +      rm "$sourceDifferencePatchFile"
>      '';
>    });
> +
> +  mkCheckpointedBuild = lib.warn
> +    "`mkCheckpointedBuild` is deprecated, use `mkCheckpointBuild` instead!"
> +    mkCheckpointBuild;

I'd prefer a deprecation warning still. Some people have already been linked to the original PR and probably tried it out. And it doesn't hurt to have such a warning :)
