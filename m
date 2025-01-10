From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pycrdt: 0.10.9 -> 0.12.8
Date: Fri, 10 Jan 2025 07:04:14 +0000
Message-ID: <370369.rc1909913879@nixpkgs.nixlore.dev>
In-Reply-To: <370369.patch.8b57c1dcaa37@nixpkgs.nixlore.dev>
References: <370369@nixpkgs.nixlore.dev> <370369.patch.8b57c1dcaa37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370369#discussion_r1909913879
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycrdt-websocket/default.nix b/pkgs/development/python-modules/pycrdt-websocket/default.nix
> @@ -26,18 +26,22 @@
> [...]
> +    hash = "sha256-VK4nSsxF/FbCnyS1RM/JHCPS0Omj4rvdwjzLNDq2hjk=";
>    };
>  
>    build-system = [ hatchling ];
>  
> +  pythonRelaxDeps = [
> +    "pycrdt"
> +  ];

Unless other packages require a newer version of pycrdt, I don't see the need to upgrade by relaxing the restrictions.
It may be a meaningless upper bound, but these two libraries are tied together and I would like to follow them upstream as much as possible.
