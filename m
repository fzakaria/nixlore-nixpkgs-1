From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: propagate sdkRoot via extraBuildInputs
Date: Thu, 02 May 2024 10:38:25 +0000
Message-ID: <308366.rc1587414899@nixpkgs.nixlore.dev>
In-Reply-To: <308366.patch.881fca6e6836@nixpkgs.nixlore.dev>
References: <308366@nixpkgs.nixlore.dev> <308366.patch.881fca6e6836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308366#discussion_r1587414899
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/sdkRoot.nix b/pkgs/os-specific/darwin/apple-sdk/sdkRoot.nix
> @@ -41,28 +41,24 @@ runCommand "sdkroot-${sdkVersion}" { } ''
> [...]
> +    local cflagsVar=NIX_CFLAGS_COMPILE\''${role_post}
> +    if [[ ! \''${!cflagsVar} =~ isysroot ]]; then
>        export NIX_CFLAGS_COMPILE\''${role_post}+=' -isysroot $out/${sdkName}.sdk'
>      fi
>    }
> 
>    # See ../../../build-support/setup-hooks/role.bash
>    getTargetRole

```suggestion
```

If the below is correct I believe this no longer serves a purpose. Actually seems to be redundant even without the change from target to host offset because this sets role_post, which is unset right after.
