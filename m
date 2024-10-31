From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: bump dotnet version 7 -> 8
Date: Thu, 31 Oct 2024 04:45:01 +0000
Message-ID: <340611.rc1823766836@nixpkgs.nixlore.dev>
In-Reply-To: <340611.patch.71b36a1b261c@nixpkgs.nixlore.dev>
References: <340611@nixpkgs.nixlore.dev> <340611.patch.71b36a1b261c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340611#discussion_r1823766836
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/openutau/default.nix b/pkgs/applications/audio/openutau/default.nix
> @@ -37,11 +37,11 @@ buildDotnetModule rec {
> [...]
> 
> -  # net7.0 replacement needed until upstream bumps to dotnet 7
> +  # net8.0 replacement needed until upstream bumps to dotnet 8
>    postPatch = ''
>      substituteInPlace OpenUtau/OpenUtau.csproj OpenUtau.Test/OpenUtau.Test.csproj --replace \
>        '<TargetFramework>net6.0</TargetFramework>' \
> -      '<TargetFramework>net7.0</TargetFramework>'
> +      '<TargetFramework>net8.0</TargetFramework>'

Is there a reason why we're patching this? .NET 6 is an LTS release and isn't EOL yet.
