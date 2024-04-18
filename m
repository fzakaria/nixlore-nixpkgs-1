From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Thu, 18 Apr 2024 11:27:29 +0000
Message-ID: <270372.rc1570532985@nixpkgs.nixlore.dev>
In-Reply-To: <270372.rc1565982909@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev> <270372.rc1565982909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1570532985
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

I guess they're probably [doing something like this](https://stackoverflow.com/a/837501/2391965). If `argv[0]` isn't used, I guess we'll have to patch the source?

Maybe upstream would accept a PR allowing the exe location to be manually specified, e.g. via a cli option.
