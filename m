From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 20 Dec 2023 12:09:43 +0000
Message-ID: <273740.rc1432636868@nixpkgs.nixlore.dev>
In-Reply-To: <273740.patch.04f1b554cede@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.patch.04f1b554cede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1432636868
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/default.nix b/pkgs/tools/typesetting/tectonic/default.nix
> @@ -23,8 +32,20 @@ rustPlatform.buildRustPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # Provides a version lock of the tectonic web bundle for reproducible builds
> +    # by specifying the environment variable `TECTONIC_WEB_BUNDLE_LOCKED`.
> +    # Upstream PR: https://github.com/tectonic-typesetting/tectonic/pull/1131
> +    # This patch should be removed once the upstream PR is merged
> +    (fetchpatch {

What is the point in fetching the patch if you don't inject the `$TECTONIC_WEB_BUNDLE_LOCKED` variable? I'm a rather against this patch, but even if I do accept it, It doesn't make sense to me to add it here unconditionally, vs only in the main `tectonic` derivation. Note also that you anyway need to `overrideAttrs` since you rely upon build time environment variable.
