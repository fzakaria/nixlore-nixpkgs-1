From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: 1.0.0 -> 1.0.1
Date: Tue, 31 Dec 2024 21:36:08 +0000
Message-ID: <369782.rc1900273281@nixpkgs.nixlore.dev>
In-Reply-To: <369782.r2526712066@nixpkgs.nixlore.dev>
References: <369782@nixpkgs.nixlore.dev> <369782.r2526712066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369782#discussion_r1900273281
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/darwin.nix b/pkgs/by-name/gh/ghostty/darwin.nix
> @@ -15,7 +15,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    src = fetchurl {
>      url = "https://release.files.ghostty.org/${finalAttrs.version}/Ghostty.dmg";
> -    sha256 = "sha256-CR96Kz9BYKFtfVKygiEku51XFJk4FfYqfXACeYQ3JlI=";
> +    sha256 = "0qs64x4gn0lgqcvbyc118sfq268b7jinqwn4rmdj2b8ps75nh3s0";

```suggestion
    sha256 = "sha256-QA9oy9EXLSFbzcRybKM8CxmBnUYhML82w48C+0gnRmM=";
```

Nit, but we should be using SRI hashes
```
> nix hash convert --hash-algo sha256 --to sri 0qs64x4gn0lgqcvbyc118sfq268b7jinqwn4rmdj2b8ps75nh3s0
sha256-QA9oy9EXLSFbzcRybKM8CxmBnUYhML82w48C+0gnRmM=
```
