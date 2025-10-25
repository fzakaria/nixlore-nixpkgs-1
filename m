From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diebahn: fix build on Darwin
Date: Sat, 25 Oct 2025 19:19:54 +0000
Message-ID: <262663.rc2463003750@nixpkgs.nixlore.dev>
In-Reply-To: <262663.patch.6c799bae33bc@nixpkgs.nixlore.dev>
References: <262663@nixpkgs.nixlore.dev> <262663.patch.6c799bae33bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262663#discussion_r2463003750
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/diebahn/default.nix b/pkgs/applications/misc/diebahn/default.nix
> @@ -54,9 +55,19 @@ stdenv.mkDerivation rec {
> [...]
> +    CoreFoundation
> +    Foundation
> +    Security
> +  ]);
> +
> +  # Darwin needs to link against gettext from nixpkgs instead of the one vendored by gettext-sys
> +  # because the vendored copy does not build with newer versions of clang.
> +  env = lib.optionalAttrs stdenv.isDarwin {

What's the reason we only do this on Darwin? Isn't it preferred to unvendor gettext everywhere?
