From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: fix build on Apple Silicon
Date: Fri, 07 Mar 2025 09:43:54 +0000
Message-ID: <387163.rc1984756545@nixpkgs.nixlore.dev>
In-Reply-To: <387163.rc1984543823@nixpkgs.nixlore.dev>
References: <387163@nixpkgs.nixlore.dev> <387163.rc1984543823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387163#discussion_r1984756545
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -170,7 +173,11 @@ stdenv.mkDerivation rec {
> [...]
>      ++ lib.optional stdenv.hostPlatform.isStatic "--disable-inprocess-agent"
>      ++ lib.optional enableDebuginfod "--with-debuginfod=yes"
> -    ++ lib.optional (!enableSim) "--disable-sim";
> +    ++ lib.optional (!enableSim) "--disable-sim"
> +    # Workaround for Apple Silicon, "--target" must be "faked", see eg: https://github.com/Homebrew/homebrew-core/pull/209753
> +    ++ lib.optional (
> +      stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
> +    ) "--target=x86_64-apple-darwin";

Oh. I just realized you pass `x86_64` for `aarch64` host /o\
