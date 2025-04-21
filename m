From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove references to deprecated `darwin.Libsystem` stub
Date: Mon, 21 Apr 2025 19:54:27 +0000
Message-ID: <400424.rc2052923006@nixpkgs.nixlore.dev>
In-Reply-To: <400424.rc2052012431@nixpkgs.nixlore.dev>
References: <400424@nixpkgs.nixlore.dev> <400424.rc2052012431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400424#discussion_r2052923006
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
> @@ -62,16 +61,10 @@ stdenv.mkDerivation {
> [...]
> -      sed -i '/^PATH=/d' config/_arch-n-opsys base/runtime/config/gen-posix-names.sh
> -      echo SRCARCHIVEURL="file:/$TMP" > config/srcarchiveurl
> -    ''
> -    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> -      # Locate standard headers like <unistd.h>
> -      substituteInPlace base/runtime/config/gen-posix-names.sh \
> -        --replace "\$SDK_PATH/usr" "${Libsystem}"
> -    '';

I don’t think it is necessary. If you look at [the source](https://github.com/smlnj/legacy/blob/f7a4ecd7a176e3309e8009970ef8a08bb59d8f37/base/runtime/config/gen-posix-names.sh#L43-L94), it only applies to what they call `x86-darwin`, which to my understanding is the 32‐bit `i686-darwin` platform that we no longer support in Nixpkgs at all. The `amd64-darwin` path does `` XCODE_SDK_PATH=`xcrun --show-sdk-path` ``, which is exactly the correct thing to do, both with the native Apple toolchain and with the new Nixpkgs Darwin SDK pattern. I checked other parts of the build system too, and it seemed like they should all do the right thing on `x86_64-darwin`.

Note that `darwin.Libsystem` has been an empty stub package since 24.11, so insofar as this was necessary it would have been broken for an entire release cycle already.
