From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39.doc: fix build with sphinx >= 5.3.0
Date: Sun, 17 Mar 2024 06:18:39 +0000
Message-ID: <296225.rc1527421903@nixpkgs.nixlore.dev>
In-Reply-To: <296225.patch.b51c572c62c2@nixpkgs.nixlore.dev>
References: <296225@nixpkgs.nixlore.dev> <296225.patch.b51c572c62c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296225#discussion_r1527421903
X-GitHub-Login: kirillrdy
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

 `fetchpatch` can be used instead of commiting patch to nixpkgs

https://github.com/python/cpython/pull/99358/commits/192a19b0fd179a41c24cacde364b818a5988063a
