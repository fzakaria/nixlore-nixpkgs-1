From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: refactor update-script and update rke2 channel versions
Date: Wed, 02 Oct 2024 07:22:16 +0000
Message-ID: <344692.rc1783944019@nixpkgs.nixlore.dev>
In-Reply-To: <344692.patch.7174e0a62765@nixpkgs.nixlore.dev>
References: <344692@nixpkgs.nixlore.dev> <344692.patch.7174e0a62765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344692#discussion_r1783944019
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/update-script.sh b/pkgs/applications/networking/cluster/rke2/update-script.sh
> @@ -1,49 +1,41 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p curl git gnugrep gnused yq-go nix-prefetch
> +#!nix-shell -i bash -p curl git gnugrep gnused yq-go nix-prefetch go
>  
> -set -x -eu -o pipefail
> +set -x -e -o pipefail

Why not keep `-u`? It's useful to detect typos and unused variables.
