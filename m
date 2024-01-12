From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: drop unzip
Date: Fri, 12 Jan 2024 18:18:29 +0000
Message-ID: <279934.rc1450786582@nixpkgs.nixlore.dev>
In-Reply-To: <279934.patch.c28c56f37907@nixpkgs.nixlore.dev>
References: <279934@nixpkgs.nixlore.dev> <279934.patch.c28c56f37907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279934#discussion_r1450786582
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -5,7 +5,7 @@
>  # (e.g. due to minor changes in the compression algorithm, or changes
>  # in timestamps).
>  
> -{ lib, fetchurl, unzip, glibcLocalesUtf8 }:
> +{ lib, fetchurl, unpackZip ? true, unzip, glibcLocalesUtf8 }:

Usually parameters enabling optional features are called [`withFoo`](https://github.com/NixOS/nixpkgs/blob/98426e81f4e2b8446c9ccb1fca584adb2c6a804b/pkgs/os-specific/linux/systemd/default.nix#L88), so I'd have expected this parameter to be named `withUnzip` instead of `unpackZip`.
