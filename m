From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openra: release-20231010 -> release-20250330, init bleed, add updateScript
Date: Sat, 31 May 2025 11:55:34 +0000
Message-ID: <395209.rc2117748511@nixpkgs.nixlore.dev>
In-Reply-To: <395209.rc2100757003@nixpkgs.nixlore.dev>
References: <395209@nixpkgs.nixlore.dev> <395209.rc2100757003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395209#discussion_r2117748511
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
> @@ -7,28 +7,51 @@
> [...]
> +      sdk = dotnetCorePackages.sdk_8_0;
> +      runtime = dotnetCorePackages.runtime_8_0;
> +    };
> +  };
>  
> -  nugetDeps = engine.deps;
> +  dotnet-sdk = lib.getAttrFromPath [ engine.dotnetVersion "sdk" ] dotnetVersions;
> +  dotnet-runtime = lib.getAttrFromPath [ engine.dotnetVersion "runtime" ] dotnetVersions;

good point, updated
