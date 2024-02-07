From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Wed, 07 Feb 2024 18:16:42 +0000
Message-ID: <278969.rc1481901599@nixpkgs.nixlore.dev>
In-Reply-To: <278969.patch.eeb1b2ffec93@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.patch.eeb1b2ffec93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1481901599
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
> @@ -31,29 +32,56 @@ let
> [...]
> +    substituteInPlace cmd/nvidia-ctk/hook/update-ldcache/update-ldcache.go \
> +      --replace '/sbin/ldconfig' '${lib.getBin glibc}/sbin/ldconfig'
>    '';
>  
> -  ldflags = [ "-s" "-w" ];
> +  # Try to keep this close to the ldflags in the original Makefile. See:
> +  # https://gitlab.com/nvidia/container-toolkit/container-toolkit/-/blob/03cbf9c6cd26c75afef8a2dd68e0306aace80401/Makefile#L64
> +  ldflags = [ "-extldflags=-Wl,-z,lazy" "-s" "-w" "-X" "${cliVersionPackage}.version=${version}" ];

Let's add comments explaining the flags. Looking at the manual:

- `-z lazy` self-explanatory, although I don't see how it's necessary;
- `-s` is "`--strip-all` symbols";
- `-w` is "suppress warnings and errors" - this one I think we should try removing;
- `-X` is `-X, --discard-locals        Discard temporary local symbols (default)`
