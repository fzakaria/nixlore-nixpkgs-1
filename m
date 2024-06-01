From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mainsail: refactor to build from source
Date: Sat, 01 Jun 2024 00:24:34 +0000
Message-ID: <316290.rc1623060919@nixpkgs.nixlore.dev>
In-Reply-To: <316290.patch.153754ee8ec7@nixpkgs.nixlore.dev>
References: <316290@nixpkgs.nixlore.dev> <316290.patch.153754ee8ec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316290#discussion_r1623060919
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mainsail/default.nix b/pkgs/applications/misc/mainsail/default.nix
> @@ -1,26 +1,33 @@
> [...]
> +      hash = "sha256-N0tm36YMRRrkyuIwzcYbDo1DHesAnJ2s2g0KCms3h5I=";
>    };
>  
> -  dontConfigure = true;
> -  dontBuild = true;
> +  npmDepsHash = "sha256-z6Fo0XAds/F0Ig+nUE3O16gmH0EVcpML3K8cdKhkJzg=";
> +
> +  env.CYPRESS_INSTALL_BINARY = "0";

Can you document what this does and why it's needed in a comment?
