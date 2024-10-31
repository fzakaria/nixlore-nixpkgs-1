From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: refactor new sdk pattern; switch to apple-sdk_15; 7.1.4 -> 7.1.5
Date: Thu, 31 Oct 2024 23:00:07 +0000
Message-ID: <352621.rc1825264215@nixpkgs.nixlore.dev>
In-Reply-To: <352621.rc1825262491@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev> <352621.rc1825262491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621#discussion_r1825264215
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yabai/package.nix b/pkgs/by-name/ya/yabai/package.nix
> @@ -56,38 +53,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        --replace-fail "clang" "${stdenv.cc.targetPrefix}clang"
> -      '';
> +  postPatch = # bash
> +    ''
> +      # aarch64 code is compiled on all targets, which causes our Apple SDK headers to error out.
> +      # Since multilib doesn't work on darwin i dont know of a better way of handling this.
> +      substituteInPlace makefile \
> +      --replace-fail "-arch arm64e" "" \

```bash
 > ld: warning: ignoring file /private/tmp/nix-build-yabai-7.1.4.drv-0/payload-8bb724/payload-arm64e.o, building for macOS-arm64 but attempting to link with file built for unknown-arm64e
       > ld: warning: ignoring file /private/tmp/nix-build-yabai-7.1.4.drv-0/payload-ce652e/payload-arm64e.o, building for macOS-arm64 but attempting to link with file built for unknown-arm64e
       > fatal error: /nix/store/wli7d4k9sh4c6fwarw3afc5g5axwbjm8-cctools-binutils-darwin-1010.6/bin/lipo: /private/tmp/nix-build-yabai-7.1.4.drv-0/payload-e8e57e/payload-arm64.out and /private/tmp/nix-build-yabai-7.1.4.drv-0/payload-56e39e/payload-arm64e.out have the same architectures (arm64) and can't be in the same fat output file
       > clang: error: lipo command failed with exit code 1 (use -v to see invocation)
       > fatal error: /nix/store/wli7d4k9sh4c6fwarw3afc5g5axwbjm8-cctools-binutils-darwin-1010.6/bin/lipo: /private/tmp/nix-build-yabai-7.1.4.drv-0/payload-515dcf/payload-arm64.out and /private/tmp/nix-build-yabai-7.1.4.drv-0/payload-cdef29/payload-arm64e.out have the same architectures (arm64) and can't be in the same fat output file
       > clang: error: lipo command failed with exit code 1 (use -v to see invocation)
