From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Upgrade openwrt packages
Date: Thu, 07 Dec 2023 01:43:18 +0000
Message-ID: <270761.rc1418196405@nixpkgs.nixlore.dev>
In-Reply-To: <270761.patch.b91ec1976c39@nixpkgs.nixlore.dev>
References: <270761@nixpkgs.nixlore.dev> <270761.patch.b91ec1976c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270761#discussion_r1418196405
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netifd/default.nix b/pkgs/tools/networking/netifd/default.nix
> @@ -1,17 +1,49 @@
> [...]
> +    uci
> +    ubus
> +    json_c
> +    udebug
> +  ];
> +
> +  nativeBuildInputs = [
> +    libnl.dev

Why is this in `nativeBuildInputs` ?

`tree $(nix-build -A libnl.dev)` shows nothing but headers and the `.pc` files.
