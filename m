From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Thu, 17 Apr 2025 02:56:11 +0000
Message-ID: <398813.rc2048106021@nixpkgs.nixlore.dev>
In-Reply-To: <398813.rc2048048360@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev> <398813.rc2048048360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2048106021
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph5/default.nix b/pkgs/applications/networking/geph5/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    libxkbcommon
> +    openssl
> +    jemalloc
> +    sqlite
> +    vulkan-loader
> +    wayland
> +  ];
> +

> > This package may require patch to ensure runtime dependencies (e.g., `ip` and `iptables` commands) are available in nix: https://github.com/geph-official/geph5/blob/d793aa89e862e11464c46f5cc0ab1b6011215f07/binaries/geph5-client/src/vpn/linux.rs#L33 https://github.com/geph-official/geph5/blob/d793aa89e862e11464c46f5cc0ab1b6011215f07/binaries/geph5-client/src/vpn/linux_routing_setup.sh#L1
> 
> Can you give some examples? I'm not quite sure how it should be done.

https://github.com/NixOS/nixpkgs/blob/c02cda63633f02749b3bc95992be02289e03b0b0/pkgs/by-name/op/opensnitch/package.nix#L89

or `substituteInPlace` the shell script.
