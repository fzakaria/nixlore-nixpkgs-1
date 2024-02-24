From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin: small fixes
Date: Sat, 24 Feb 2024 03:00:44 +0000
Message-ID: <290719.rc1501326793@nixpkgs.nixlore.dev>
In-Reply-To: <290719.rc1501272706@nixpkgs.nixlore.dev>
References: <290719@nixpkgs.nixlore.dev> <290719.rc1501272706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290719#discussion_r1501326793
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -19,12 +20,28 @@ rustPlatform.buildRustPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # atuin with bash-preexec wasn't recording history properly after searching,
> +    # backport recent fix until next release
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/atuinsh/atuin/pull/1729.patch";
> +      sha256 = "sha256-cG99aLKs5msatT7vXiX9Rn5xur2WUjQ/U33nOxuon7I=";

Sure. Checked content matches:
```
$ curl -L https://patch-diff.githubusercontent.com/raw/atuinsh/atuin/pull/1729.patch | b2sum
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3005    0  3005    0     0   8921      0 --:--:-- --:--:-- --:--:--  8943
5f270fcc3b6f9a84ef196162e9a16945858ea403081f702e36f6a98fa87288dc0a9d79ccd8093f2ddfd9980beded0cb4f5742a24d63fcd05fd0df5ddb60bfab0  -

$ curl -L https://github.com/atuinsh/atuin/commit/cb11af25afddbad552d337a9c82e74ac4302feca.patch | b2sum
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3005  100  3005    0     0   8089      0 --:--:-- --:--:-- --:--:--  8099
5f270fcc3b6f9a84ef196162e9a16945858ea403081f702e36f6a98fa87288dc0a9d79ccd8093f2ddfd9980beded0cb4f5742a24d63fcd05fd0df5ddb60bfab0  -
```
