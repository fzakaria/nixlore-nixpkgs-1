From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jx: 2.1.155 -> 3.10.146
Date: Sat, 08 Jun 2024 14:02:06 +0000
Message-ID: <316368.rc1632048918@nixpkgs.nixlore.dev>
In-Reply-To: <316368.rc1632000979@nixpkgs.nixlore.dev>
References: <316368@nixpkgs.nixlore.dev> <316368.rc1632000979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316368#discussion_r1632048918
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/jx/default.nix b/pkgs/applications/networking/cluster/jx/default.nix
> @@ -1,49 +1,49 @@
> [...]
>  
> -  doCheck = false;
> +  subPackages = [ "cmd" ];
>  
> -  subPackages = [ "cmd/jx" ];
> -
> -  nativeBuildInputs = [ installShellFiles ];
> +  CGO_ENABLED = 0;

Upstream does because it is kind of the best way they have to produce something that will in most cases. nixpkgs is in a different situation since we are in control of what the binary will use.

Anyway this probably a discussion that should occur outside of a specific PR doing the upgrade of a package and I have no strong opinion. Anyway we are still in a better place with this package upgraded :+1:
