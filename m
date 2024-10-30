From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] darwin: set the minimum version to macOS 11.3; nixos/doc/rl-2505: announce macOS version support policy
Date: Wed, 30 Oct 2024 05:26:37 +0000
Message-ID: <352129.rc1821899668@nixpkgs.nixlore.dev>
In-Reply-To: <352129.rc1821829047@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev> <352129.rc1821829047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129#discussion_r1821899668
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -66,12 +66,7 @@ makeScopeWithSplicing' {
> [...]
>  
> -  # Pick an SDK
> -  apple_sdk = {
> -    "10.12" = apple_sdk_10_12;
> -    "11.0" = apple_sdk_11_0;
> -  }.${stdenv.hostPlatform.darwinSdkVersion}
> -  or (throw "Unsupported sdk: ${stdenv.hostPlatform.darwinSdkVersion}");
> +  apple_sdk = apple_sdk_11_0;

oh yeah, I forget `apple-sdk` is the thing now -- and since that uses `darwinSdkVersion` I guess the assert I was looking for is not needed.
