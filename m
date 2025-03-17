From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus: 3.2.0 -> 5.2.0
Date: Mon, 17 Mar 2025 22:04:47 +0000
Message-ID: <385730.rc1999738951@nixpkgs.nixlore.dev>
In-Reply-To: <385730.patch.6d0969e84d07@nixpkgs.nixlore.dev>
References: <385730@nixpkgs.nixlore.dev> <385730.patch.6d0969e84d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385730#discussion_r1999738951
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xeus/package.nix b/pkgs/by-name/xe/xeus/package.nix
> @@ -37,11 +37,13 @@ stdenv.mkDerivation (finalAttrs: {
>    doCheck = true;
>    preCheck = ''export LD_LIBRARY_PATH=$PWD'';
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };

You need `nix-update-script` as input on the top.
