From: "r3n3gad3p3arl" <r3n3gad3p3arl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: bump dotnet version 7 -> 8
Date: Thu, 14 Nov 2024 03:52:22 +0000
Message-ID: <340611.rc1841524188@nixpkgs.nixlore.dev>
In-Reply-To: <340611.rc1823766836@nixpkgs.nixlore.dev>
References: <340611@nixpkgs.nixlore.dev> <340611.rc1823766836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340611#discussion_r1841524188
X-GitHub-Login: r3n3gad3p3arl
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

.NET 6 just went EOL as of Nov. 12. As of now, the defaults for `dotnet-sdk` and `dotnet-runtime` still point to .NET 6, but this will likely change soon. I have no idea how long it will take for upstream to update to .NET 8. I would say that the patch is appropriate in this case, but I'm open to further discussion.
