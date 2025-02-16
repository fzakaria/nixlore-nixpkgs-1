From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: fix building with llvm
Date: Sun, 16 Feb 2025 14:56:15 +0000
Message-ID: <374237.rc1957345535@nixpkgs.nixlore.dev>
In-Reply-To: <374237.patch.98844ab4347e@nixpkgs.nixlore.dev>
References: <374237@nixpkgs.nixlore.dev> <374237.patch.98844ab4347e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374237#discussion_r1957345535
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libaom/package.nix b/pkgs/by-name/li/libaom/package.nix
> @@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
>        "-DCONFIG_TUNE_VMAF=1"
>      ]
>      ++ lib.optionals (isCross && !stdenv.hostPlatform.isx86) [
> -      "-DCMAKE_ASM_COMPILER=${stdenv.cc.targetPrefix}as"
> +      "-DCMAKE_ASM_COMPILER=${lib.getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"

From `as` to `cc`? I'm confused.
