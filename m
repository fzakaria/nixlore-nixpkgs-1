From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-sync-server: init at 2.1.2, nixos/lx-music-sync-server: init module
Date: Thu, 16 May 2024 16:14:08 +0000
Message-ID: <311637.rc1603669811@nixpkgs.nixlore.dev>
In-Reply-To: <311637.patch.f804f324486b@nixpkgs.nixlore.dev>
References: <311637@nixpkgs.nixlore.dev> <311637.patch.f804f324486b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311637#discussion_r1603669811
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lx-music-sync-server/package.nix b/pkgs/by-name/lx/lx-music-sync-server/package.nix
> @@ -21,14 +22,25 @@ buildNpmPackage rec {
> [...]
> -    makeWrapper ${nodejs}/bin/node $out/bin/lx-music-sync-server \
> -        --add-flags "$out/lib/node_modules/lx-music-sync-server/index.js"
> +    cat << EOF > $out/bin/lx-music-sync-server
> +    #!${bash}/bin/bash
> +    if [ -z \$LOG_PATH ]; then
> +        export LOG_PATH="/var/log/lx-music-sync-server"
> +    fi
> +    if [ -z \$DATA_PATH ]; then

Same quoting problem here.
