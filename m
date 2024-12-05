From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: nixfmt output of nuget-to-nix
Date: Thu, 05 Dec 2024 15:50:27 +0000
Message-ID: <361579.rc1871629300@nixpkgs.nixlore.dev>
In-Reply-To: <361579.patch.8fb55a6eb93c@nixpkgs.nixlore.dev>
References: <361579@nixpkgs.nixlore.dev> <361579.patch.8fb55a6eb93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361579#discussion_r1871629300
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
> @@ -31,6 +31,12 @@ buildDotnetModule rec {
>        --replace-fail 'net6.0' 'net8.0'
>    '';
>  
> +  preConfigureNuGet = ''

@gepbird I reverted 7cd9f932236ead6a8af90c3618406845b3111a56 from #361251 because it seems to break fetching:

```
Executing dotnetConfigureHook
  Determining projects to restore...
/tmp/fetch-deps-scarab-2.5.0.0.G6UknQ/source/Scarab/Scarab.csproj : error NU1103: Unable to find a stable package Avalonia with version (>= 11.0.0)
/tmp/fetch-deps-scarab-2.5.0.0.G6UknQ/source/Scarab/Scarab.csproj : error NU1103:   - Found 1016 version(s) in Avalonia Nightly [ Nearest version: 11.0.999-cibuild0023504-beta ]
/tmp/fetch-deps-scarab-2.5.0.0.G6UknQ/source/Scarab/Scarab.csproj : error NU1103:   - Found 25 version(s) in AvaloniaCI [ Nearest version: 0.10.999-cibuild0014036-beta ]
/tmp/fetch-deps-scarab-2.5.0.0.G6UknQ/source/Scarab/Scarab.csproj : error NU1103:   - Found 0 version(s) in _nix
[...]
```
