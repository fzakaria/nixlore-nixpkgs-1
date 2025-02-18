From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310/python311: fix failing tests with openssl >= 3.4
Date: Tue, 18 Feb 2025 23:29:28 +0000
Message-ID: <382794.rc1960732725@nixpkgs.nixlore.dev>
In-Reply-To: <382794.patch.964b5727cb21@nixpkgs.nixlore.dev>
References: <382794@nixpkgs.nixlore.dev> <382794.patch.964b5727cb21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382794#discussion_r1960732725
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -299,6 +299,15 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # fix failing tests with openssl >= 3.4
> +    # https://github.com/python/cpython/pull/127361
> +  ] ++ optionals (pythonAtLeast "3.10" && pythonOlder "3.11") [
> +    ./3.10/raise-OSError-for-ERR_LIB_SYS.patch
> +  ] ++ optionals (pythonAtLeast "3.11" && pythonOlder "3.12") [
> +    (fetchpatch {
> +      url = "https://github.com/python/cpython/commit/f4b31edf2d9d72878dab1f66a36913b5bcc848ec.patch";
> +      sha256 = "sha256-w7zZMp0yqyi4h5oG8sK4z9BwNEkqg4Ar+en3nlWcxh0=";

```suggestion
      hash = "sha256-w7zZMp0yqyi4h5oG8sK4z9BwNEkqg4Ar+en3nlWcxh0=";
```
