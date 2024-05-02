From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: propagate sdkRoot via extraBuildInputs
Date: Thu, 02 May 2024 10:36:03 +0000
Message-ID: <308366.rc1587412701@nixpkgs.nixlore.dev>
In-Reply-To: <308366.patch.881fca6e6836@nixpkgs.nixlore.dev>
References: <308366@nixpkgs.nixlore.dev> <308366.patch.881fca6e6836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308366#discussion_r1587412701
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/sdkRoot.nix b/pkgs/os-specific/darwin/apple-sdk/sdkRoot.nix
> @@ -41,28 +41,24 @@ runCommand "sdkroot-${sdkVersion}" { } ''
> 
>    install -D '${../../../build-support/setup-hooks/role.bash}' "$out/nix-support/setup-hook"
>    cat >> "$out/nix-support/setup-hook" <<-hook
> -  #

So we're dropping the exception when the hook isn't a build-time dependency and we're not doing a native compile?

Seems like a good thing to have it apply consistently.
