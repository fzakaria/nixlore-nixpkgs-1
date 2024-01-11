From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-23.11] checkpointBuildTools: init
Date: Thu, 11 Jan 2024 13:34:55 +0000
Message-ID: <279953.rc1448875366@nixpkgs.nixlore.dev>
In-Reply-To: <279953.patch.a3b90e768b8d@nixpkgs.nixlore.dev>
References: <279953@nixpkgs.nixlore.dev> <279953.patch.a3b90e768b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279953#discussion_r1448875366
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

```suggestion
    "`mkCheckpointedBuild` is deprecated; use `mkCheckpointBuild` instead."
```

"," doesn't join sentences; only clauses. However, ";" can and "." does.
