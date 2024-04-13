From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nftables: split python package from main
Date: Sat, 13 Apr 2024 22:56:44 +0000
Message-ID: <276123.rc1564302260@nixpkgs.nixlore.dev>
In-Reply-To: <276123.patch.9b8156b4a44c@nixpkgs.nixlore.dev>
References: <276123@nixpkgs.nixlore.dev> <276123.patch.9b8156b4a44c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276123#discussion_r1564302260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nftables/python.nix b/pkgs/os-specific/linux/nftables/python.nix
> @@ -0,0 +1,26 @@
> [...]
> +      --replace-fail "libnftables.so.1" "${nftables}/lib/libnftables.so.1"
> +  '';
> +
> +  setSourceRoot = "sourceRoot=$(echo */py)";
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  pyproject = true;

We usually write pyproject straight after version
