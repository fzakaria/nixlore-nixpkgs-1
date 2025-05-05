From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: arm64 and Darwin ZHF fixes
Date: Mon, 05 May 2025 00:33:53 +0000
Message-ID: <404240.rc2072756297@nixpkgs.nixlore.dev>
In-Reply-To: <404240.rc2072736756@nixpkgs.nixlore.dev>
References: <404240@nixpkgs.nixlore.dev> <404240.rc2072736756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404240#discussion_r2072756297
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/ponyc/package.nix b/pkgs/by-name/po/ponyc/package.nix
> @@ -80,24 +73,40 @@ stdenv.mkDerivation (rec {
> [...]
> +      # Replace downloads with local copies.
> +      substituteInPlace lib/CMakeLists.txt \
> +          --replace-fail "https://github.com/google/benchmark/archive/v$benchmarkRev.tar.gz" "$NIX_BUILD_TOP/deps/benchmark-$benchmarkRev.tar" \
> +          --replace-fail "https://github.com/google/googletest/archive/refs/tags/v$googletestRev.tar.gz" "$NIX_BUILD_TOP/deps/googletest-$googletestRev.tar"
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      # Patch for libsystem location needs to take SDKROOT into account.
> +      libSystem=$SDKROOT/usr substituteAll ${./fix-darwin-build.patch} fix-darwin-build.patch

The approach I’ve seen used elsewhere in nixpkgs is to apply the patch then `substituteInPlace` the patched file with a comment why `replaceVars` can’t be used (e.g., as below, after adding the patch to `patches`).

```nix
# As we need to reference $SDKROOT, we can’t use `replaceVars` here.
substituteInPlace src/libponyc/codegen/genexe.c \
  --replace-fail '@libSystem@' "$SDKROOT/usr"
```

Alternatively, you could use `apple-sdk.sdkroot`. It bypasses the SDK override mechanism, but it would work directly with `replaceVars`. Just set `libSystem` to `"${apple-sdk.sdkroot}/lib"`.
