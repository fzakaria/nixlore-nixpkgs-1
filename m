From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcp: fix build on darwin
Date: Tue, 22 Jul 2025 14:48:30 +0000
Message-ID: <418144.rc2222796520@nixpkgs.nixlore.dev>
In-Reply-To: <418144.patch.257439de746a@nixpkgs.nixlore.dev>
References: <418144@nixpkgs.nixlore.dev> <418144.patch.257439de746a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418144#discussion_r2222796520
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcp/package.nix b/pkgs/by-name/xc/xcp/package.nix
> @@ -32,6 +33,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    # STDOUT: 12:20:56 [WARN] Socket copy not supported by this OS: /private/tmp/nix-build-xcp-0.24.1.drv-0/source/targ>
> +    #
> +    # STDERR:
> +    #
> +    # thread 'test_sockets_dir::test_with_parallel_file_driver' panicked at tests/common.rs:1178:5:
> +    # assertion failed: to.exists()
> +     "--skip=test_socket_file::test_with_parallel_file_driver"
> +     "--skip=test_sockets_dir::test_with_parallel_file_driver"

Formatting:

```suggestion
   "--skip=test_socket_file::test_with_parallel_file_driver"
   "--skip=test_sockets_dir::test_with_parallel_file_driver"
```
