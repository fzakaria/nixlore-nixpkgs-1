From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix read out of range on aarch64 16k pages builds
Date: Mon, 16 Dec 2024 11:42:29 +0000
Message-ID: <365364.rc1886674015@nixpkgs.nixlore.dev>
In-Reply-To: <365364.patch.608b73b8be01@nixpkgs.nixlore.dev>
References: <365364@nixpkgs.nixlore.dev> <365364.patch.608b73b8be01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365364#discussion_r1886674015
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -522,6 +522,13 @@ let
> [...]
>          })
> +      ]
> +      ++ lib.optionals (chromiumVersionAtLeast "131" && stdenv.hostPlatform.isAarch64) [
> +        # Reverts decommit pooled pages which causes random crashes of tabs on systems
> +        # with page sizes different than 4k. It 'supports' runtime page sizes, but has
> +        # a hardcode for aarch64 systems.
> +        # https://issues.chromium.org/issues/378017037
> +        ./patches/chromium-131-aarch64-page-sizes.patch

Instead of vendoring the revert manually we generally prefer referencing original commit with the `revert` flag set. Unfortunately fetching a patch from gitiles is a bit involved but this should work:

```suggestion
        (fetchpatch {
          name = "reverted-v8-decommit-pooled-paged-by-default.patch";
          # https://chromium-review.googlesource.com/c/v8/v8/+/5864909
          url = "https://chromium.googlesource.com/v8/v8/+/1ab1a14ad97394d384d8dc6de51bb229625e66d6^!?format=TEXT";
          decode = "base64 -d";
          stripLen = 1;
          extraPrefix = "v8/";
          revert = true;
          hash = "sha256-PuinMLhJ2W4KPXI5K0ujw85ENTB1wG7Hv785SZ55xnY=";
        })
```
