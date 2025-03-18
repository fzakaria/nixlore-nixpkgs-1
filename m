From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ynetd.hardened: add pow-solver binary
Date: Tue, 18 Mar 2025 14:24:19 +0000
Message-ID: <390843.rc2001181046@nixpkgs.nixlore.dev>
In-Reply-To: <390843.rc2000971098@nixpkgs.nixlore.dev>
References: <390843@nixpkgs.nixlore.dev> <390843.rc2000971098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390843#discussion_r2001181046
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yn/ynetd/hardened.nix b/pkgs/by-name/yn/ynetd/hardened.nix
> @@ -12,9 +13,16 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-hUEZZEulmaV3KfKOqE1wl7y4SRUn2/HoOjVDabk5+YA=";
>    };
>  
> +  buildInputs = [ pkgs.openssl ];
> +
> +  buildPhase = ''
> +    make ynetd pow-solver
> +  '';

Oh nifty, somehow I missed that
