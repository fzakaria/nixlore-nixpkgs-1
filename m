From: "alaviss" <alaviss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nftables: split python package from main
Date: Sun, 14 Apr 2024 16:44:31 +0000
Message-ID: <276123.rc1564807354@nixpkgs.nixlore.dev>
In-Reply-To: <276123.rc1564302151@nixpkgs.nixlore.dev>
References: <276123@nixpkgs.nixlore.dev> <276123.rc1564302151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276123#discussion_r1564807354
X-GitHub-Login: alaviss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nftables/python.nix b/pkgs/os-specific/linux/nftables/python.nix
> @@ -0,0 +1,26 @@
> [...]
> +  setSourceRoot = "sourceRoot=$(echo */py)";
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  pyproject = true;
> +  pythonImportsCheck = [ "nftables" ];
> +
> +  meta = {

`nftables.meta` contains `mainProgram`, which is not a thing for this package.
