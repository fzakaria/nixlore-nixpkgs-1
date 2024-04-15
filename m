From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Mon, 15 Apr 2024 15:27:50 +0000
Message-ID: <270372.rc1565982909@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1565982909
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexus-mods-app/package.nix b/pkgs/by-name/ne/nexus-mods-app/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  ];
> +
> +  nugetDeps = ./deps.nix;
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +
> +  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [desktop-file-utils]}" ];

Adding `"--argv0"` to the `makeWrapper` args [_might_](https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2057107698) help fix the nxm handler desktop entry.
