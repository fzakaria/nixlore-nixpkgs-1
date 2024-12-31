From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bms-to-osu: init at 2.5-unstable-2025-01-14
Date: Tue, 31 Dec 2024 20:58:41 +0000
Message-ID: <366957.rc1900265527@nixpkgs.nixlore.dev>
In-Reply-To: <366957.rc1900101525@nixpkgs.nixlore.dev>
References: <366957@nixpkgs.nixlore.dev> <366957.rc1900101525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366957#discussion_r1900265527
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bms-to-osu/package.nix b/pkgs/by-name/bm/bms-to-osu/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ":"
> +    "${ffmpeg}/bin"
> +  ];
> +
> +  nugetDeps = ./deps.json;
> +  projectFile = "BmsToOsu.sln";
> +  executables = [ "BmsToOsu" ];
> +  dotnet-runtime = dotnetCorePackages.runtime_6_0;

```nix
  postPatch = ''
    sed -i 's|<TargetFramework>net6.0</|<TargetFramework>net8.0</|' BmsToOsu/BmsToOsu.csproj
  '';
```
This seems to work. Do I need to switch to .NET 8.0?
