From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:50:15 +0000
Message-ID: <346043.rc1786880928@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786170785@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786170785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786880928
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix
> @@ -0,0 +1,50 @@
> [...]
> +      cp '${plists."Architectures.xcspec"}' "$specspath/Architectures.xcspec"
> +      cp '${plists."PackageTypes.xcspec"}' "$specspath/PackageTypes.xcspec"
> +      cp '${plists."ProductTypes.xcspec"}' "$specspath/ProductTypes.xcspec"
> +
> +      mkdir -p "$out/usr/bin"
> +      ln -s '${xcbuild.xcrun}/bin/xcrun' "$out/usr/bin/xcrun"
> +
> +      # Include `libtool` in the toolchain, so `xcrun -find libtool` can find it without requiring `cctools.libtool`

Propagating `libtool` would cause conflicts with GNU Libtool. That’s why it’s not included in darwin.binutils. However, `xcrun --find libtool` on a native toolchain always returns Apple’s `libtool`. This is duplicating that behavior by putting it in the SDK’s toolchain definition.
