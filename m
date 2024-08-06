From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] iproute2: fix static build again
Date: Tue, 06 Aug 2024 11:50:17 +0000
Message-ID: <331699.rc1705399707@nixpkgs.nixlore.dev>
In-Reply-To: <331699.patch.571e1a8251ee@nixpkgs.nixlore.dev>
References: <331699@nixpkgs.nixlore.dev> <331699.patch.571e1a8251ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331699#discussion_r1705399707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iproute/default.nix b/pkgs/os-specific/linux/iproute/default.nix
> @@ -47,9 +47,11 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [ db iptables libmnl  ]
>      # needed to uploaded bpf programs
> -    ++ lib.optionals (!stdenv.hostPlatform.isStatic) [ elfutils ];
> +    ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
> +      elfutils libbpf
> +  ];
>  
>    enableParallelBuilding = true;

Please add pkgsStatic.iproute2 to passthru.tests.
