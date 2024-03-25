From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 19:11:15 +0000
Message-ID: <287609.rc1538109472@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1538070063@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1538070063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1538109472
X-GitHub-Login: reckenrode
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

Treating it as a constraint is needed to make updating SDKs not be a breaking change. Otherwise, updating from the 14.0 to the 14.3 SDK would break everything that used `overrideSDK stdenv "14.0";`. The constraint for a bare number would be similar to a `^` constraint with some special handling for Darwin SDK versioning.

For example:`14.0` would match `14.3` but not `15`; `10.13` would match `10.13.6` but not `10.14`.

(Supporting other types of constraints later is possible, but I don’t see a use case for SDK versioning.)
