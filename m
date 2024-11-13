From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.temporalio: init at 1.11.0
Date: Wed, 13 Nov 2024 00:34:45 +0000
Message-ID: <353720.rc1839080099@nixpkgs.nixlore.dev>
In-Reply-To: <353720.patch.74f7060a723b@nixpkgs.nixlore.dev>
References: <353720@nixpkgs.nixlore.dev> <353720.patch.74f7060a723b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353720#discussion_r1839080099
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    setuptools-rust
> +  ];
> +
> +  dependencies = [
> +    protobuf
> +    python-dateutil
> +    types-protobuf
> +  ];

```suggestion
  dependencies = [
    protobuf
    types-protobuf
    typing-extensions
  ] ++ lib.optional (pythonOlder "3.11") python-dateutil;
```
https://github.com/temporalio/sdk-python/blob/b16215104069f798b79592679d8a16dd3d702883/pyproject.toml#L33-L41
