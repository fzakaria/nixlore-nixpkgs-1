From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: rewrite
Date: Sun, 28 Jan 2024 10:05:10 +0000
Message-ID: <284473.rc1468808649@nixpkgs.nixlore.dev>
In-Reply-To: <284473.rc1468807899@nixpkgs.nixlore.dev>
References: <284473@nixpkgs.nixlore.dev> <284473.rc1468807899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284473#discussion_r1468808649
X-GitHub-Login: K900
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

I don't actually know where we got those, because upstream definitely doesn't use them: https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tree/copy-firmware.sh#n32
