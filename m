From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: 0.1.158 -> 0.1.327
Date: Thu, 18 Jan 2024 14:01:44 +0000
Message-ID: <274049.rc1457484664@nixpkgs.nixlore.dev>
In-Reply-To: <274049.patch.9afd42537cdc@nixpkgs.nixlore.dev>
References: <274049@nixpkgs.nixlore.dev> <274049.patch.9afd42537cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274049#discussion_r1457484664
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/openutau/default.nix b/pkgs/applications/audio/openutau/default.nix
> @@ -58,11 +44,15 @@ buildDotnetModule rec {
> [...]
>    postPatch = ''
>      substituteInPlace OpenUtau/OpenUtau.csproj OpenUtau.Test/OpenUtau.Test.csproj --replace \
>        '<TargetFramework>net6.0</TargetFramework>' \
>        '<TargetFramework>net7.0</TargetFramework>'
> +
> +    substituteInPlace OpenUtau/Program.cs --replace \
> +      '/usr/bin/fc-match' \
> +      '${lib.getBin fontconfig}/bin/fc-match'

```suggestion
      '${lib.getExe' fontconfig "fc-match"}'
```
