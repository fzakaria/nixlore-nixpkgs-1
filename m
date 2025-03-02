From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: support zstd and none as compression methods
Date: Sun, 02 Mar 2025 23:29:28 +0000
Message-ID: <376365.rc1976746358@nixpkgs.nixlore.dev>
In-Reply-To: <376365.rc1976613767@nixpkgs.nixlore.dev>
References: <376365@nixpkgs.nixlore.dev> <376365.rc1976613767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376365#discussion_r1976746358
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache/make-binary-cache.py b/pkgs/build-support/binary-cache/make-binary-cache.py
> @@ -10,44 +11,64 @@ def dropPrefix(path, nixPrefix):
> [...]
> +        "none": "",
> +        "xz": "| xz -c",
> +        "zstd": "| zstd",
> +    }[args.compression]
> +
> +    compressionExtension = {
> +        "none": "",
> +        "xz": ".xz",

You're right, that would probably have made more sense. But it seems not to matter since the tests pass.
