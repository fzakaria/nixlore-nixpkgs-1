From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: build from source
Date: Sun, 02 Jun 2024 19:54:47 +0000
Message-ID: <316329.rc1623642870@nixpkgs.nixlore.dev>
In-Reply-To: <316329.patch.fbe20f603bb6@nixpkgs.nixlore.dev>
References: <316329@nixpkgs.nixlore.dev> <316329.patch.fbe20f603bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316329#discussion_r1623642870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
> @@ -54,11 +75,10 @@ buildGoModule rec {
> [...]
>    ];
>  
> -  outputs = [ "out" "data" ];
> -
>    postInstall = ''
>      mkdir $data
> -    cp -R ./{public,templates,options} $data
> +    cp -R ${frontend}/public $data/

Can we symlink instead?
