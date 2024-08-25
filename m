From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] protonvpn-gui: 4.3.0 -> 4.4.4
Date: Sun, 25 Aug 2024 13:11:05 +0000
Message-ID: <334674.rc1730336935@nixpkgs.nixlore.dev>
In-Reply-To: <334674.patch.301d342dca3d@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev> <334674.patch.301d342dca3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674#discussion_r1730336935
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-killswitch-network-manager-wireguard/default.nix b/pkgs/development/python-modules/proton-vpn-killswitch-network-manager-wireguard/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    proton-vpn-logger
> +    pycairo
> +    pygobject3
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.cfg \
> +      --replace "--cov=proton.vpn.killswitch.backend.linux.wireguard --cov-report=html --cov-report=term" ""

How about using `pytest-cov-stub`?
