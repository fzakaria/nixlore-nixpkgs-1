From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin: small fixes
Date: Fri, 23 Feb 2024 23:41:36 +0000
Message-ID: <290719.rc1501272706@nixpkgs.nixlore.dev>
In-Reply-To: <290719.patch.c74bfa05e22b@nixpkgs.nixlore.dev>
References: <290719@nixpkgs.nixlore.dev> <290719.patch.c74bfa05e22b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290719#discussion_r1501272706
X-GitHub-Login: SuperSandro2000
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

```suggestion
    # backport recent fix until next release
    # https://github.com/atuinsh/atuin/pull/1729
    (fetchpatch {
      url = "https://github.com/atuinsh/atuin/commit/cb11af25afddbad552d337a9c82e74ac4302feca.patch.patch";
      sha256 = "sha256-cG99aLKs5msatT7vXiX9Rn5xur2WUjQ/U33nOxuon7I=";
```
lets use a nicer URL
