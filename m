From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:01:36 +0000
Message-ID: <346043.rc1786185970@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786185970
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    if lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "11" then
> +      lib.versions.majorMinor stdenv.hostPlatform.darwinSdkVersion
> +    else
> +      lib.versions.major stdenv.hostPlatform.darwinSdkVersion
> +  ),
> +  # Enabling bootstrap disables propagation. Defaults to `false` (meaning to propagate certain packages and `xcrun`)
> +  # except in stage0 of the Darwin stdenv bootstrap.
> +  enableBootstrap ? stdenv.name == "bootstrap-stage0-stdenv-darwin",

How come we can use this here, but an earlier commit still had to manually override `enableBootstrap` based on the package name?
