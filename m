From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39.doc: fix build with sphinx >= 5.3.0
Date: Wed, 20 Mar 2024 15:31:41 +0000
Message-ID: <296225.rc1532307679@nixpkgs.nixlore.dev>
In-Reply-To: <296225.rc1527421903@nixpkgs.nixlore.dev>
References: <296225@nixpkgs.nixlore.dev> <296225.rc1527421903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296225#discussion_r1532307679
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -604,6 +604,11 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
>        inherit src;
>        name = "python${pythonVersion}-${version}-doc";
>  
> +      patches = optionals (pythonAtLeast "3.9" && pythonOlder "3.10") [
> +        # https://github.com/python/cpython/issues/98366
> +        ./3.9/fix-sphinx-gettext.patch

Ah, I had thought the restriction on using `fetchpatch` applied to anything in the file, but it makes sense that it wouldn't apply for this derivation, since it's in `passthru`.

Fixed.
