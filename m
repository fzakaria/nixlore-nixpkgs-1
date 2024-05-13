From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agrep: fix build failure
Date: Mon, 13 May 2024 23:39:33 +0000
Message-ID: <310847.rc1599212125@nixpkgs.nixlore.dev>
In-Reply-To: <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
References: <310847@nixpkgs.nixlore.dev> <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310847#discussion_r1599212125
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/agrep/default.nix b/pkgs/tools/text/agrep/default.nix
> @@ -1,33 +1,42 @@
> [...]
> +}:
> +let
> +  # This repository has numbered versions, but not Git tags.
> +  rev = "b7d180fe73636740f694ec60c1ffab52b06e7150";
> +in
>  stdenv.mkDerivation {
>    pname = "agrep";
>    version = "3.41.5";

```suggestion
  version = "3.41.5-unstable-2022-03-23";
```
Please add `-unstable-YYYY-MM-DD` when we use HEAD.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
