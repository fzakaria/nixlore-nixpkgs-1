From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jx: 2.1.155 -> 3.10.146
Date: Sat, 08 Jun 2024 11:08:33 +0000
Message-ID: <316368.rc1632024931@nixpkgs.nixlore.dev>
In-Reply-To: <316368.rc1632000979@nixpkgs.nixlore.dev>
References: <316368@nixpkgs.nixlore.dev> <316368.rc1632000979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316368#discussion_r1632024931
X-GitHub-Login: katexochen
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

It is good practice to disable cgo where possible. Just nicer to have a static build. Should be part of buildGoModule, too, but backwards compat...
Upstream also disables cgo for their release builds: https://github.com/jenkins-x/jx/blob/c297bef1a209dcba111006dfdb68c206912994e2/.goreleaser.yml#L3
