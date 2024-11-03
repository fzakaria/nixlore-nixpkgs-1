From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: revise Darwin SDK documentation
Date: Sun, 03 Nov 2024 17:36:08 +0000
Message-ID: <353439.rc1827029129@nixpkgs.nixlore.dev>
In-Reply-To: <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
References: <353439@nixpkgs.nixlore.dev> <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353439#discussion_r1827029129
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -140,81 +118,61 @@ Some common issues when packaging software for Darwin:
> [...]
> -- The legacy SDKs packages are still available in the `darwin` package set under their existing names, but all packages in these SDKs (frameworks, libraries, etc) are stub packages for evaluation compatibility.
> +You may see references to `darwin.apple_sdk.frameworks`. This is the legacy SDK pattern, and it is being phased out. All packages in `darwin.apple_sdk`, `darwin.apple_sdk_11_0`, and `darwin.apple_sdk_12_3` are stubs that do nothing. If your derivation references them, you can delete them. The default SDK should be enough to build your package.
>  
> -  In most cases, a derivation can be updated by deleting all of its SDK inputs (frameworks, libraries, etc). If you had to override the SDK, see below for how to do that using the new SDK pattern. If your derivation depends on the layout of the old frameworks or other internal details, you have more work to do.
> +Note: the new SDK pattern uses the name `apple-sdk` to better align with nixpkgs naming conventions. The legacy SDK pattern  uses `apple_sdk`. You always know you are using the old SDK pattern if the name is `apple_sdk`.
>  
> -  When a package depended on the location of frameworks, references to those framework packages can usually be replaced with `${apple-sdk.sdkroot}/System` or `$SDKROOT/System`. For example, if you substituted `${darwin.apple_sdk.frameworks.OpenGL}/Library/Frameworks/OpenGL.framework` in your derivation, you should replace it with `${apple-sdk.sdkroot}/System/Library/Frameworks/OpenGL.framework` or `$SDKROOT/System/Library/Frameworks`. The latter is preferred because it supports using the SDK that is resolved when multiple SDKs are propagated (see above).
> +Some derivations may depend on the location of frameworks in those old packages. To update your derivation to find them in the new SDK, use `$SDKROOT` instead in `preConfigure`.  For example, if you substitute `${darwin.apple_sdk.frameworks.OpenGL}/Library/Frameworks/OpenGL.framework` in `postPatch`, replace it with `$SDKROOT/System/Library/Frameworks` in `preConfigure`.

Even nicer is to just replace `-F` with `-iframeworkwithsysroot`, a la https://gitlab.freedesktop.org/xorg/lib/libapplewm/-/commit/be972ebc3a97292e7d2b2350eff55ae12df99a42. Or in many cases this could be removed entirely, I think.
