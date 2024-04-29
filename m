From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] python3Packages.plaso: init at 20240308
Date: Mon, 29 Apr 2024 13:16:15 +0000
Message-ID: <307751.rc1583072692@nixpkgs.nixlore.dev>
In-Reply-To: <307751.patch.d76ef29cb268@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev> <307751.patch.d76ef29cb268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751#discussion_r1583072692
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/acstore/default.nix b/pkgs/development/python-modules/acstore/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ pyyaml ];
> +
> +  disabled = pythonOlder "3.8";
> +
> +  pythonImportsCheck = [ pname ];

```suggestion
  pythonImportsCheck = [ "acstore" ];
```
Please don't reuse pname here, since pname and module name are semantically different.
