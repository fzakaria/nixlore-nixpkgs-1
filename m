From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-poppler: init at 0.4.1
Date: Tue, 29 Oct 2024 09:04:01 +0000
Message-ID: <351620.rc1820387901@nixpkgs.nixlore.dev>
In-Reply-To: <351620.patch.aa8854e169ac@nixpkgs.nixlore.dev>
References: <351620@nixpkgs.nixlore.dev> <351620.patch.aa8854e169ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351620#discussion_r1820387901
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-poppler/default.nix b/pkgs/development/python-modules/python-poppler/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  patches = [
> +    # Prevent Meson from downloading pybind11, use system version instead
> +    ./use_system_pybind11.patch
> +  ];
> +
> +  build-system = [ setuptools ];

```suggestion
  build-system = [ meson-python ];
```
https://github.com/cbrunet/python-poppler/blob/7bfcf8243e0162dba87791e928a644efac807a27/pyproject.toml#L1-L3
