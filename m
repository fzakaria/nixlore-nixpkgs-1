From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: propagate sdkRoot via extraBuildInputs
Date: Thu, 02 May 2024 10:43:44 +0000
Message-ID: <308366.rc1587420708@nixpkgs.nixlore.dev>
In-Reply-To: <308366.patch.881fca6e6836@nixpkgs.nixlore.dev>
References: <308366@nixpkgs.nixlore.dev> <308366.patch.881fca6e6836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308366#discussion_r1587420708
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/sdkRoot.nix b/pkgs/os-specific/darwin/apple-sdk/sdkRoot.nix
> @@ -41,28 +41,24 @@ runCommand "sdkroot-${sdkVersion}" { } ''
> [...]
>      fi
>    }
> 
>    # See ../../../build-support/setup-hooks/role.bash
>    getTargetRole
> 
> -  addEnvHooks "\$targetOffset" sdkRootHook
> +  addEnvHooks "\$hostOffset" sdkRootHook

This means we run the hooks in the context of the host rather than the target? Because the SDK root is necessary during the build rather than at run-time?
