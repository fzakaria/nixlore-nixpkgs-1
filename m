From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: rewrite
Date: Sun, 28 Jan 2024 10:04:06 +0000
Message-ID: <284473.rc1468808431@nixpkgs.nixlore.dev>
In-Reply-To: <284473.rc1468807301@nixpkgs.nixlore.dev>
References: <284473@nixpkgs.nixlore.dev> <284473.rc1468807301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284473#discussion_r1468808431
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/compress-firmware.py b/pkgs/build-support/kernel/compress-firmware.py
> @@ -0,0 +1,70 @@
> [...]
> +def compress_all(items: typing.Iterable[tuple[pathlib.Path, pathlib.Path]]):
> +    cores = os.getenv("NIX_BUILD_CORES")
> +    if cores is not None:
> +        cores = int(cores)
> +    multiprocessing.Pool(cores).starmap(compress_one, items, chunksize=16)
> +
> +
> +@click.command()

Not really, I can get rid of it.
