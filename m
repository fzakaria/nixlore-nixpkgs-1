From: "aurreland" <aurreland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sat, 03 Aug 2024 10:56:11 +0000
Message-ID: <331491.rc1702695596@nixpkgs.nixlore.dev>
In-Reply-To: <331491.rc1702330657@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.rc1702330657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1702695596
X-GitHub-Login: aurreland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''
> +      mkdir -p $out/Applications
> +      cp -r ./material_maker.app $out/Applications
> +    ''
> +    + ''
> +      runHook postInstall
> +    '';

We'll maybe need to also link the examples as it is maybe used by the app, need some testing. I think it's cleaner to declare the outputsToInstall but I'm not sure. I will change some things to add the isLinux and fix the commit and will push this evening.
