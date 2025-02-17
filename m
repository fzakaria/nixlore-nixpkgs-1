From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310/python311: fix failing tests with openssl >= 3.4
Date: Mon, 17 Feb 2025 14:19:23 +0000
Message-ID: <382794.rc1958317786@nixpkgs.nixlore.dev>
In-Reply-To: <382794.patch.964b5727cb21@nixpkgs.nixlore.dev>
References: <382794@nixpkgs.nixlore.dev> <382794.patch.964b5727cb21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382794#discussion_r1958317786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -299,6 +299,13 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
>    ] ++ optionals (pythonOlder "3.12") [
>      # https://github.com/python/cpython/issues/90656
>      ./loongarch-support.patch
> +  ] ++ optionals (pythonAtLeast "3.11" && pythonOlder "3.12") [
> +    # fix failing tests with openssl >= 3.4
> +    # https://github.com/python/cpython/pull/127361
> +    (fetchpatch {
> +      url = "https://github.com/python/cpython/commit/11e0523eb363b7def4bc64d24a04e88d8670a691.patch";

```suggestion
      url = "https://github.com/python/cpython/commit/f4b31edf2d9d72878dab1f66a36913b5bcc848ec.patch";
```
we should probably take the final commit that got merged
