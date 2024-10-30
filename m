From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] darwin: set the minimum version to macOS 11.3; nixos/doc/rl-2505: announce macOS version support policy
Date: Wed, 30 Oct 2024 04:12:05 +0000
Message-ID: <352129.rc1821839724@nixpkgs.nixlore.dev>
In-Reply-To: <352129.rc1821829047@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev> <352129.rc1821829047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129#discussion_r1821839724
X-GitHub-Login: emilazy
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

Hmm, since this is now just a compatibility alias that is going away by the next time this changes in 25.11, it seems fine? I struggle to imagine how it could break Android eval if it’s not even accessing the platform.

I thought about adding an assert to `apple-sdk` to make sure that the platform fields are updated to the right minor version when the SDK is bumped, but I couldn’t quite think of a properly elegant way to do it, and since our minimum supported macOS release is going to continue to be years old it seems unlikely they’ll get minor SDK updates very often.
