From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 19:25:18 +0000
Message-ID: <287609.rc1538125486@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1538070063@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1538070063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1538125486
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

The interpretation of a string argument can change, that seems sensible. But I could see a use for `darwinMaxSdkVersion` for example, probably with a name that doesn't imply it means something similar to `darwinMinSdkVersion`.

It's true that the APIs are probably stable enough that it's not very important though.
