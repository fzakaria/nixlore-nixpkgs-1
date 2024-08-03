From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add AssettoServer 0.0.54
Date: Sat, 03 Aug 2024 15:43:09 +0000
Message-ID: <304103.rc1702809456@nixpkgs.nixlore.dev>
In-Reply-To: <304103.patch.700952feb2a8@nixpkgs.nixlore.dev>
References: <304103@nixpkgs.nixlore.dev> <304103.patch.700952feb2a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304103#discussion_r1702809456
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/assetto-server/package.nix b/pkgs/by-name/as/assetto-server/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  selfContainedBuild = true;
> +
> +  projectFile = "AssettoServer/AssettoServer.csproj";
> +  nugetDeps = ./deps.nix;
> +
> +  meta = with lib; {
> +    homepage = "https://assettoserver.org/";
> +    description = "Custom Assetto Corsa server with focus on freeroam";

```suggestion
    description = "Custom Assetto Corsa server with focus on freeroam";
    changelog = "https://github.com/compujuckel/AssettoServer/releases/tag/v${version}";
    mainProgram = "AssettoServer";
    platforms = with lib.platforms; [ "x86_64-linux" "aarch64-linux" ];
```
