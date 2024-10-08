From: "crumohr" <crumohr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: refactor update-script and update rke2 channel versions
Date: Tue, 08 Oct 2024 08:28:42 +0000
Message-ID: <344692.rc1791435314@nixpkgs.nixlore.dev>
In-Reply-To: <344692.rc1783944019@nixpkgs.nixlore.dev>
References: <344692@nixpkgs.nixlore.dev> <344692.rc1783944019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344692#discussion_r1791435314
X-GitHub-Login: crumohr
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

Inside of this script we execute another script from the Rancher repository. There are some unused variables in there, which is ok. With `set -x -eu -o pipefail` we are unable to execute that script successfully.
