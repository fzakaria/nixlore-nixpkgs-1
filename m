From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ada-url: init at 2.7.7
Date: Wed, 03 Apr 2024 11:51:00 +0000
Message-ID: <297294.rc1549579589@nixpkgs.nixlore.dev>
In-Reply-To: <297294.rc1540518726@nixpkgs.nixlore.dev>
References: <297294@nixpkgs.nixlore.dev> <297294.rc1540518726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297294#discussion_r1549579589
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/ada-url/package.nix b/pkgs/by-name/ad/ada-url/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  cpm-cmake,
> +  simdjson,
> +  cmake,
> +  cxxopts,
> +}:

I took a look at it, and it seems that there is an ambiguous situation:

The [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/264f5eb58cadb4592f588f1d7a77c060a0769297/CONTRIBUTING.md?plain=1#L675) showcase the compact style:

```nix
{ lib
, fetchFromGitHub
, stdenv
, cpm-cmake
, simdjson
, cmake
, cxxopts,
}:
```
while the RFC 0166 formatter rewrite it the following way
```nix
{
  lib,
  fetchFromGitHub,
  stdenv,
  cpm-cmake,
  simdjson,
  cmake,
  cxxopts,
}:
```

I will seek for some help to clarify which is best to use
