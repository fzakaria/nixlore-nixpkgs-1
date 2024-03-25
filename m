From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 18:38:41 +0000
Message-ID: <287609.rc1538070063@nixpkgs.nixlore.dev>
In-Reply-To: <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1538070063
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,412 @@
> [...]
> +      newVersion = {
> +        inherit (stdenv.hostPlatform) darwinMinVersion darwinSdkVersion;
> +      } // (if lib.isAttrs sdkVersion then sdkVersion else { darwinSdkVersion = sdkVersion; });
> +
> +      inherit (newVersion) darwinMinVersion darwinSdkVersion;
> +
> +      # Used to get an SDK version corresponding to the requested `darwinSdkVersion`.
> +      # TODO: Treat `darwinSdkVersion` as a constraint rather than as an exact version.

This would be cool but maybe we should have a `darwinSdkConstraint` argument instead when this happens. No serious need to discuss it right now though.
