From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: propagate sdkRoot via extraBuildInputs
Date: Thu, 02 May 2024 15:21:37 +0000
Message-ID: <308366.rc1587828653@nixpkgs.nixlore.dev>
In-Reply-To: <308366.rc1587412701@nixpkgs.nixlore.dev>
References: <308366@nixpkgs.nixlore.dev> <308366.rc1587412701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308366#discussion_r1587828653
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/sdkRoot.nix b/pkgs/os-specific/darwin/apple-sdk/sdkRoot.nix
> @@ -41,28 +41,24 @@ runCommand "sdkroot-${sdkVersion}" { } ''
> 
>    install -D '${../../../build-support/setup-hooks/role.bash}' "$out/nix-support/setup-hook"
>    cat >> "$out/nix-support/setup-hook" <<-hook
> -  #

It needs to be `depsHostTarget` (i.e., a `buildInput`), but the hook wasn’t being run unless I took this out. The doc seems to suggest it should work, but maybe I was doing something wrong.
