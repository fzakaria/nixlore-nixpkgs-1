From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: 4.8.2.3 -> 4.8.3.1
Date: Thu, 16 Jan 2025 19:48:03 +0000
Message-ID: <374131.rc1919116696@nixpkgs.nixlore.dev>
In-Reply-To: <374131.patch.ae02b6eae86f@nixpkgs.nixlore.dev>
References: <374131@nixpkgs.nixlore.dev> <374131.patch.ae02b6eae86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374131#discussion_r1919116696
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -63,17 +57,20 @@ let
> [...]
>      fetchSubmodules = true;
>    };
>  
> -  patches = [ ./router.patch ];
> +  inherit
> +    amnezia-tun2socks
> +    amnezia-xray
> +    ;

I believe these can be put in `passthru` instead, as to avoid them being passed as variables to the build environment (unless I missed something and that is required)
