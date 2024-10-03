From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:26:05 +0000
Message-ID: <346043.rc1786132562@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786132562
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/add-core-symbolication.nix b/pkgs/by-name/ap/apple-sdk/common/add-core-symbolication.nix
> @@ -0,0 +1,51 @@
> [...]
> +      hash = "sha256-PzvLq94eNhP0+rLwGMKcMzxuD6MlrNI7iT/eV0obtSE=";
> +    };
> +
> +    patches = [
> +      # Add missing symbol definitions needed to build `zlog` in system_cmds.
> +      # https://github.com/matthewbauer/CoreSymbolication/pull/2
> +      ../patches/0001-Add-function-definitions-needed-to-build-zlog-in-sys.patch
> +      ../patches/0002-Add-CF_EXPORT-To-const-symbols.patch

I find it a little confusing that these patches are CoreSymbolication‐specific, but are stored in a directory that makes it look like they’re general patches to the SDK.

Since we’re already sourcing this from a Nixpkgs contributor’s repo, if we have to keep doing that kind of thing, perhaps it’d be best to simply retarget to your fork, since I don’t think @matthewbauer has been active in Darwin stuff for a long time.
