From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: add withSystemVencord
Date: Sun, 21 Jan 2024 02:09:31 +0000
Message-ID: <279983.rc1460704328@nixpkgs.nixlore.dev>
In-Reply-To: <279983.rc1460117303@nixpkgs.nixlore.dev>
References: <279983@nixpkgs.nixlore.dev> <279983.rc1460117303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279983#discussion_r1460704328
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -83,9 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper
>    ];
>  
> -  patches = [
> -    (substituteAll { inherit vencord; src = ./use_system_vencord.patch; })
> -  ];
> +  patches = lib.optionals withSystemVencord (substituteAll { inherit vencord; src = ./use_system_vencord.patch; });

nice catch! thanks :)
