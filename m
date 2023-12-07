From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Upgrade openwrt packages
Date: Thu, 07 Dec 2023 01:42:53 +0000
Message-ID: <270761.rc1418196221@nixpkgs.nixlore.dev>
In-Reply-To: <270761.patch.b91ec1976c39@nixpkgs.nixlore.dev>
References: <270761@nixpkgs.nixlore.dev> <270761.patch.b91ec1976c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270761#discussion_r1418196221
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netifd/default.nix b/pkgs/tools/networking/netifd/default.nix
> @@ -1,17 +1,49 @@
> [...]
> +    libnl.dev
> +    cmake
> +    pkg-config
> +  ];
> +
> +  postPatch = ''
> +    sed "s|./make_ethtool_modes_h.sh|$PWD/make_ethtool_modes_h.sh|g" -i CMakeLists.txt
> +    sed "s|./ethtool-modes.h|$PWD/ethtool-modes.h|g" -i CMakeLists.txt

Maybe add a comment explaining why this is necessary?
