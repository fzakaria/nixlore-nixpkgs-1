From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-23.11] checkpointBuildTools: init
Date: Thu, 11 Jan 2024 13:36:45 +0000
Message-ID: <279953.rc1448877458@nixpkgs.nixlore.dev>
In-Reply-To: <279953.rc1448875366@nixpkgs.nixlore.dev>
References: <279953@nixpkgs.nixlore.dev> <279953.rc1448875366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279953#discussion_r1448877458
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/checkpoint-build.nix b/pkgs/build-support/checkpoint-build.nix
> @@ -0,0 +1,90 @@
> [...]
> +        -r ${checkpointArtifacts}/outputs/ .
> +      patch -p 1 -i "$sourceDifferencePatchFile"
> +      rm "$sourceDifferencePatchFile"
> +    '';
> +  });
> +
> +  mkCheckpointedBuild = lib.warn
> +    "`mkCheckpointedBuild` is deprecated, use `mkCheckpointBuild` instead!"

I actually expected a change to this line, reading about alias warnings, but apparently we're allowed to warn in this attribute. Not sure why, or whether this means we could warn in the aliases file, but great!
