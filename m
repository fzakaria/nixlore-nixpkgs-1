From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Sat, 03 Oct 2026 17:11:17 +0000
Message-ID: <560397.rc4174075745@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.40d3fb8ef1aa@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.40d3fb8ef1aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r4174075745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261003171117.Ppfk0BiQCPLx_cLu1Kl-bhzcAcEj1gWh05YHGKKtor4@z>

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -179,65 +274,112 @@ in
> [...]
> -          Type = "simple";
> -          Restart = "on-failure";
> +      preStart = ''
> +        # Patch Jetbrains JCEF
> +        kcefDir=${serverDir}/bin/kcef
> +        rm -rf $kcefDir
> +        mkdir -p $kcefDir
> +        ln -fs ${pkgs.jetbrains.jdk-21}/lib/openjdk/lib $kcefDir

We should get the jdk from the package
