From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix patsh cross patching
Date: Thu, 01 May 2025 07:14:38 +0000
Message-ID: <403184.rc2069925547@nixpkgs.nixlore.dev>
In-Reply-To: <403184.patch.b02060cf8e01@nixpkgs.nixlore.dev>
References: <403184@nixpkgs.nixlore.dev> <403184.patch.b02060cf8e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403184#discussion_r2069925547
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csvquote/package.nix b/pkgs/by-name/cs/csvquote/package.nix
> @@ -35,7 +39,7 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      substituteAllInPlace $out/bin/csvheader
> -    patsh $out/bin/csvheader -fs ${builtins.storeDir}
> +    patsh $out/bin/csvheader -fs ${builtins.storeDir} --path "$HOST_PATH"

Can't we wrap the `patsh` binary instead, so instead of changing every derivation we change just one? Also it would be way less error prone in future.
