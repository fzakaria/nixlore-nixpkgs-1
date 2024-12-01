From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.6.3 -> 0.7.0
Date: Sun, 01 Dec 2024 00:18:09 +0000
Message-ID: <360174.rc1864678725@nixpkgs.nixlore.dev>
In-Reply-To: <360174.rc1863836650@nixpkgs.nixlore.dev>
References: <360174@nixpkgs.nixlore.dev> <360174.rc1863836650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360174#discussion_r1864678725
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

FYI @corngood I fixed the sdk ordering. As for your other question, see above :upside_down_face:
