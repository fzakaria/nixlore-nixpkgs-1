From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix cross compilation
Date: Sun, 03 Dec 2023 20:00:10 +0000
Message-ID: <270592.rc1413197019@nixpkgs.nixlore.dev>
In-Reply-To: <270592.rc1413187180@nixpkgs.nixlore.dev>
References: <270592@nixpkgs.nixlore.dev> <270592.rc1413187180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270592#discussion_r1413197019
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -223,7 +223,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    disallowedReferences =
> -    lib.optionals (buildPackages.python3Packages.python != python)
> +    lib.optionals (buildPackages.python3Packages.python != python3Packages.python)
>        [ buildPackages.python3Packages.python ];

Actually, if you try this you will discover that samba does have multiple Pythons in its closure. Fixing that might be out of scope for this PR though.
