From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui: 4.9.5 -> 4.9.6
Date: Thu, 24 Apr 2025 12:11:07 +0000
Message-ID: <400949.rc2058240584@nixpkgs.nixlore.dev>
In-Reply-To: <400949.patch.88d498febe47@nixpkgs.nixlore.dev>
References: <400949@nixpkgs.nixlore.dev> <400949.patch.88d498febe47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400949#discussion_r2058240584
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-local-agent/default.nix b/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    rustPlatform.cargoCheckHook
> +  ];
> +
> +  installPhase = ''
> +    # manually install the python binding
> +    mkdir -p $out/${python.sitePackages}/proton/vpn/
> +    cp ./target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/libpython_proton_vpn_local_agent.so $out/${python.sitePackages}/proton/vpn/local_agent.so
> +  '';

Please run the pre and post hooks.
