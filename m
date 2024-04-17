From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Wed, 17 Apr 2024 05:03:58 +0000
Message-ID: <270372.rc1568218285@nixpkgs.nixlore.dev>
In-Reply-To: <270372.rc1565982909@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev> <270372.rc1565982909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1568218285
X-GitHub-Login: l0b0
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

I'm not entirely sure how to use it - adding `"--argv0 $out/bin/${nexus-mods-app.meta.mainProgram}"` to `makeWrapperArgs` didn't seem to fix `~/.local/share/applications/nexusmods-app-nxm.desktop`.
