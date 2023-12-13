From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 13 Dec 2023 13:56:43 +0000
Message-ID: <273740.rc1425392038@nixpkgs.nixlore.dev>
In-Reply-To: <273740.rc1425315729@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.rc1425315729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1425392038
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/wrapper.nix b/pkgs/tools/typesetting/tectonic/wrapper.nix
> @@ -0,0 +1,61 @@
> [...]
> +      This serves as a fix for:
> +      - https://github.com/tectonic-typesetting/tectonic/issues/893
> +    '';
> +    maintainers = with lib.maintainers; [ bryango ];
> +  };
> +
> +  ## produce the correct `meta.position` for `symlinkJoin`
> +  pos = builtins.unsafeGetAttrPos "description" meta;

Oh, this is a fancy trick I learned! Passing the `pos` argument to `mkDerivation` will lead to a nice source code back trace link, which will be presented on search.nixos.org.

For a usual `mkDerivation` this `pos` attribute can be automatically generated, but this is not the case for trivial builders such as `symlinkJoin`. But, we can always supply the correct `pos` ourselves. See:
https://github.com/NixOS/nixpkgs/blob/9d12c7a8167e6380add23a8060282cc2b72bd693/pkgs/stdenv/generic/make-derivation.nix#L174-L179

I will add this comment to the code.
