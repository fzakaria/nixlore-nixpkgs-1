From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add AssettoServer 0.0.54
Date: Sat, 03 Aug 2024 15:44:03 +0000
Message-ID: <304103.rc1702809752@nixpkgs.nixlore.dev>
In-Reply-To: <304103.patch.700952feb2a8@nixpkgs.nixlore.dev>
References: <304103@nixpkgs.nixlore.dev> <304103.patch.700952feb2a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304103#discussion_r1702809752
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/assetto-server/package.nix b/pkgs/by-name/as/assetto-server/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +  selfContainedBuild = true;
> +
> +  projectFile = "AssettoServer/AssettoServer.csproj";
> +  nugetDeps = ./deps.nix;
> +

```suggestion

passthru.updateScript = nix-update-script { };

```

So we get [automatic updates](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates)
