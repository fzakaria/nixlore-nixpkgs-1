From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: rewrite
Date: Sun, 28 Jan 2024 10:01:12 +0000
Message-ID: <284473.rc1468807899@nixpkgs.nixlore.dev>
In-Reply-To: <284473.patch.ebaa4e124c13@nixpkgs.nixlore.dev>
References: <284473@nixpkgs.nixlore.dev> <284473.patch.ebaa4e124c13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284473#discussion_r1468807899
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/compress-firmware.py b/pkgs/build-support/kernel/compress-firmware.py
> @@ -0,0 +1,70 @@
> [...]
> +
> +
> +import click
> +
> +
> +def compress_one(source: pathlib.Path, destination: pathlib.Path):
> +    destination.parent.mkdir(parents=True, exist_ok=True)
> +    with source.open("rb") as src, lzma.open(destination, "wb") as dst:

How do we replicate the compression parameters we used before?  Apparently there was some reason to use those particular ones.
