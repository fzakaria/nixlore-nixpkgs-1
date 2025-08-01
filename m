From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.2.0 -> 1.8.0
Date: Fri, 01 Aug 2025 11:40:18 +0000
Message-ID: <419533.rc2247767158@nixpkgs.nixlore.dev>
In-Reply-To: <419533.rc2226981399@nixpkgs.nixlore.dev>
References: <419533@nixpkgs.nixlore.dev> <419533.rc2226981399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419533#discussion_r2247767158
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -35,32 +64,99 @@ buildNpmPackage rec {
> [...]
> -    cp server/db/names.json $out/dist/names.json
> -    cp -r public $out/public
> -    cp -r node_modules $out/
>      runHook postInstall
>    '';
>  
> +  postInstall = ''
> +    sed -i '1i #! /usr/bin/env node' $out/share/pangolin/dist/{migrations,server}.mjs

This was fixed upstream, so the `postInstall` was removed.
