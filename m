From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: propagate sdkRoot via extraBuildInputs
Date: Thu, 02 May 2024 10:37:36 +0000
Message-ID: <308366.rc1587414144@nixpkgs.nixlore.dev>
In-Reply-To: <308366.patch.881fca6e6836@nixpkgs.nixlore.dev>
References: <308366@nixpkgs.nixlore.dev> <308366.patch.881fca6e6836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308366#discussion_r1587414144
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/sdkRoot.nix b/pkgs/os-specific/darwin/apple-sdk/sdkRoot.nix
> @@ -41,28 +41,24 @@ runCommand "sdkroot-${sdkVersion}" { } ''
> [...]
>      local role_post
>      getHostRoleEnvHook
> 
>      # Only set the SDK root if one has not been set via this hook or some other means.
> -    if [[ ! \$NIX_CFLAGS_COMPILE =~ isysroot ]]; then
> +    local cflagsVar=NIX_CFLAGS_COMPILE\''${role_post}
> +    if [[ ! \''${!cflagsVar} =~ isysroot ]]; then
>        export NIX_CFLAGS_COMPILE\''${role_post}+=' -isysroot $out/${sdkName}.sdk'

Don't we want to reuse the `cflagsVar` here or can you not use an indirect reference with export?
