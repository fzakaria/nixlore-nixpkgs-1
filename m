From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: rewrite
Date: Sun, 28 Jan 2024 10:04:41 +0000
Message-ID: <284473.rc1468808502@nixpkgs.nixlore.dev>
In-Reply-To: <284473.rc1468807509@nixpkgs.nixlore.dev>
References: <284473@nixpkgs.nixlore.dev> <284473.rc1468807509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284473#discussion_r1468808502
X-GitHub-Login: K900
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

You can't just concatenate a string to a path, so you'd have to stringify and then reparse and ew.
