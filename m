From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:44:30 +0000
Message-ID: <346043.rc1786159197@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786159197
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
> @@ -0,0 +1,73 @@
> [...]
> +    dontBuild = true;
> +
> +    buildInputs = [ darwin.libresolv ]; # The `configure` script requires libresolv headers.
> +
> +    # CUPS’s configure script fails to find `ar` when cross-compiling.
> +    configureFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +      "ac_cv_path_AR=${stdenv.cc.targetPrefix}ar"
> +    ];

This should work even on non‐cross, so let’s make it unconditional to avoid bitrot and to make @Ericson2314 happy.
