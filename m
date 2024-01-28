From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spotify-cli: init at 0.3.12
Date: Sun, 28 Jan 2024 17:42:40 +0000
Message-ID: <284327.rc1468909117@nixpkgs.nixlore.dev>
In-Reply-To: <284327.patch.033d82240799@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev> <284327.patch.033d82240799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327#discussion_r1468909117
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-cli/default.nix b/pkgs/applications/audio/spotify-cli/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, python3Packages, fetchFromGitHub, buildPythonPackage }:
> +
> +buildPythonPackage rec {

It seems like this package is meant to be used as an executable rather than as a library.

If that is the case, [you should use `buildPythonApplication`](https://github.com/NixOS/nixpkgs/blob/dc1a82101ced2daf22d079d9bcc596531ab9ebac/doc/languages-frameworks/python.section.md#buildpythonapplication-function-buildpythonapplication-function) instead of `buildPythonPackage`. Additionally, the package would belong under the [`pkgs/by-name` hierarchy](https://github.com/NixOS/nixpkgs/blob/dc1a82101ced2daf22d079d9bcc596531ab9ebac/pkgs/by-name/README.md).
