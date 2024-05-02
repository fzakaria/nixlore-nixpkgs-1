From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: propagate sdkRoot via extraBuildInputs
Date: Thu, 02 May 2024 15:09:56 +0000
Message-ID: <308366.rc1587811848@nixpkgs.nixlore.dev>
In-Reply-To: <308366.rc1587420708@nixpkgs.nixlore.dev>
References: <308366@nixpkgs.nixlore.dev> <308366.rc1587420708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308366#discussion_r1587811848
X-GitHub-Login: reckenrode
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

I think so? The SDK root is used by the compiler for the target system running on the host.
