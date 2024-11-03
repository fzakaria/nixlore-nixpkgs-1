From: "kpcyrd" <kpcyrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebuilderd: init at 0.22.1
Date: Sun, 03 Nov 2024 21:16:50 +0000
Message-ID: <343334.rc1827068031@nixpkgs.nixlore.dev>
In-Reply-To: <343334.rc1769304925@nixpkgs.nixlore.dev>
References: <343334@nixpkgs.nixlore.dev> <343334.rc1769304925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343334#discussion_r1827068031
X-GitHub-Login: kpcyrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rebuilderd/package.nix b/pkgs/by-name/re/rebuilderd/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    "--skip=decompress::tests::decompress_gzip_compression"
> +    "--skip=decompress::tests::decompress_xz_compression"
> +    "--skip=decompress::tests::decompress_zstd_compression"
> +    "--skip=decompress::tests::detect_bzip2_compression"
> +    "--skip=decompress::tests::detect_gzip_compression"
> +    "--skip=decompress::tests::detect_xz_compression"
> +    "--skip=decompress::tests::detect_zstd_compression"
> +    "--skip=proc::tests::hello_world"

I think the reason it was `/bin/echo` to begin with, was to ensure the code can handle if the child process has child processes on it's own (terminating the process group instead of just the child process). both `echo` and `printf` are likely going to be shell builtins.
