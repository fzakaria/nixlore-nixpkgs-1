From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 18:39:31 +0000
Message-ID: <287609.rc1538070889@nixpkgs.nixlore.dev>
In-Reply-To: <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1538070889
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,412 @@
> [...]
> +
> +      # Used to get an SDK version corresponding to the requested `darwinSdkVersion`.
> +      # TODO: Treat `darwinSdkVersion` as a constraint rather than as an exact version.
> +      resolveSDK = pkgs: pkgs.darwin."apple_sdk_${lib.replaceStrings [ "." ] [ "_" ] darwinSdkVersion}";
> +
> +      # `newSdkPackages` is constructed based on the assumption that SDK packages only
> +      # propagate versioned packages from that SDK -- that they neither propagate
> +      # unversioned packages SDK packages nor propagate non-SDK packages (such as curl).

```suggestion
      # unversioned SDK packages nor propagate non-SDK packages (such as curl).
```
