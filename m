From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.6.3 -> 0.7.0
Date: Fri, 29 Nov 2024 18:25:45 +0000
Message-ID: <360174.rc1863841460@nixpkgs.nixlore.dev>
In-Reply-To: <360174.rc1863836650@nixpkgs.nixlore.dev>
References: <360174@nixpkgs.nixlore.dev> <360174.rc1863836650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360174#discussion_r1863841460
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -59,8 +59,14 @@ buildDotnetModule (finalAttrs: {
> [...]
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +  # TODO: remove SDK 8; StrawberryShake currently needs it
> +  dotnet-sdk =
> +    with dotnetCorePackages;
> +    combinePackages [
> +      sdk_8_0

Q: do both the sdk and the runtime get installed or is one only used for _building_ the derivation?

I initially went with sdk because I guessed that the SDK was used for building and the runtime was installed as a runtime dep to allow running.

I wanted to avoid inflating the final closure installed on end-users systems, but if you think a different approach is better that's fine by me :grinning:
