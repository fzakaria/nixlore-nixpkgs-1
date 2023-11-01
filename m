From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas: fix build on 32-bit platforms
Date: Wed, 01 Nov 2023 20:44:40 +0000
Message-ID: <264813.rc1379314147@nixpkgs.nixlore.dev>
In-Reply-To: <264813.rc1379310314@nixpkgs.nixlore.dev>
References: <264813@nixpkgs.nixlore.dev> <264813.rc1379310314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264813#discussion_r1379314147
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -227,6 +227,9 @@ buildPythonPackage rec {
>      "test_binops"
>      # These tests are unreliable on aarch64-darwin. See https://github.com/pandas-dev/pandas/issues/38921.
>      "test_rolling"
> +  ] ++ lib.optional stdenv.is32bit [
> +    # https://github.com/pandas-dev/pandas/issues/55789

Done!
