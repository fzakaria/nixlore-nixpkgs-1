From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jx: 2.1.155 -> 3.10.146
Date: Sat, 08 Jun 2024 09:38:02 +0000
Message-ID: <316368.rc1632000864@nixpkgs.nixlore.dev>
In-Reply-To: <316368.patch.00e6e2df8d6a@nixpkgs.nixlore.dev>
References: <316368@nixpkgs.nixlore.dev> <316368.patch.00e6e2df8d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316368#discussion_r1632000864
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/jx/default.nix b/pkgs/applications/networking/cluster/jx/default.nix
> @@ -1,49 +1,49 @@
> [...]
> -  doCheck = false;
> +  subPackages = [ "cmd" ];
>  
> -  subPackages = [ "cmd/jx" ];
> -
> -  nativeBuildInputs = [ installShellFiles ];
> +  CGO_ENABLED = 0;
> +  env.COSIGN_EXPERIMENTAL = "true";

Do we need this? I'm not sure to see how `cosign` would be called in our context.
