From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: fix darwin SDK lookup
Date: Sat, 25 Jan 2025 12:51:47 +0000
Message-ID: <376427.rc1929537914@nixpkgs.nixlore.dev>
In-Reply-To: <376427.rc1929537804@nixpkgs.nixlore.dev>
References: <376427@nixpkgs.nixlore.dev> <376427.rc1929537804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376427#discussion_r1929537914
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.11/default.nix b/pkgs/development/compilers/zig/0.11/default.nix
> @@ -58,12 +59,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # location, which does not work in the darwin sandbox.
> +    # We can just provide "xcrun" instead as it is part of the darwin stdenv.
> +    # Upstream issue: https://github.com/ziglang/zig/issues/22600
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      substituteInPlace lib/std/zig/system/darwin.zig \
> +        --replace-fail /usr/bin/xcrun xcrun \
> +        --replace-fail /usr/bin/xcode-select '${lib.getExe' xcbuild "xcode-select"}'
> +    '';

This also applies to code above, but I don't know how you can select a range of lines in GitHub PR reviews
