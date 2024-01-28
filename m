From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: rewrite
Date: Sun, 28 Jan 2024 09:58:09 +0000
Message-ID: <284473.rc1468807509@nixpkgs.nixlore.dev>
In-Reply-To: <284473.patch.ebaa4e124c13@nixpkgs.nixlore.dev>
References: <284473@nixpkgs.nixlore.dev> <284473.patch.ebaa4e124c13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284473#discussion_r1468807509
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/compress-firmware.py b/pkgs/build-support/kernel/compress-firmware.py
> @@ -0,0 +1,70 @@
> [...]
> +)
> +def main(source: pathlib.Path, destination: pathlib.Path):
> +    files_to_compress = {}
> +
> +    for path in source.rglob("*"):
> +        if path.is_file():
> +            out_path = destination / path.relative_to(source)
> +            out_path = out_path.with_suffix(out_path.suffix + '.xz')

What does this do that just concatenating ".xz" wouldn't?
