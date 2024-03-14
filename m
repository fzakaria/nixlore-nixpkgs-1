From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: use pytest-benchmark to disable benchmarks
Date: Thu, 14 Mar 2024 13:49:37 +0000
Message-ID: <295857.rc1524916802@nixpkgs.nixlore.dev>
In-Reply-To: <295857.rc1524848726@nixpkgs.nixlore.dev>
References: <295857@nixpkgs.nixlore.dev> <295857.rc1524848726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295857#discussion_r1524916802
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -234,18 +234,19 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>    nativeInstallCheckInputs = with python3.pkgs; [
>      pytestCheckHook
> +    pytest-benchmark

The tests complained about the missing fixture, and pytest-benchmark kinda offers the best targeting mechanism to disable all benchmark tests.

I also tried modifying the `disabledTestPaths`, but with limited time I could not get it to work.
