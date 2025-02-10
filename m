From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: Fix dependency cycle between `out` and `lib` outputs
Date: Mon, 10 Feb 2025 02:17:32 +0000
Message-ID: <380775.rc1948321450@nixpkgs.nixlore.dev>
In-Reply-To: <380775.rc1948302693@nixpkgs.nixlore.dev>
References: <380775@nixpkgs.nixlore.dev> <380775.rc1948302693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380775#discussion_r1948321450
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb.nix b/pkgs/development/compilers/llvm/common/lldb.nix
> @@ -54,9 +54,9 @@ stdenv.mkDerivation (rec {
>    src = src';
>    inherit patches;
>  
> -  # LLDB expects to find the path to `bin` relative to `lib` on Darwin. It can’t be patched with the location of
> -  # the `lib` output because that would create a cycle between it and the `out` output.
> -  outputs = [ "out" "dev" ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ "lib" ];
> +  # There is no `lib` output because some of the files in `$out/lib` depend on files in `$out/bin`.
> +  # (For example, `$out/lib/python3.12/site-packages/lldb/lldb-argdumper` is a symlink to `$out/bin/lldb-argdumper`.)

Thanks for the review. Amended to keep the comment as additional rationale for omitting the `lib` output.
