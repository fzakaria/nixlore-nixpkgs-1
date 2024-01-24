From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Wed, 24 Jan 2024 16:21:08 +0000
Message-ID: <278969.rc1465186950@nixpkgs.nixlore.dev>
In-Reply-To: <278969.patch.eeb1b2ffec93@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.patch.eeb1b2ffec93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1465186950
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
> @@ -26,26 +27,41 @@ let
> [...]
> +      --replace '/sbin/ldconfig' '${lib.getBin glibc}/sbin/ldconfig'
> +
> +    substituteInPlace cmd/nvidia-ctk/hook/update-ldcache/update-ldcache.go \
> +      --replace '/sbin/ldconfig' '${lib.getBin glibc}/sbin/ldconfig'
>    '';
>  
> -  ldflags = [ "-s" "-w" ];
> +  ldflags = [ "-extldflags=-Wl,-z,lazy" "-s" "-w" ];

Nit: a comment on what's this mean and why is this necessary
