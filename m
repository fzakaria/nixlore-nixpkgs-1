From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.scipy: attempt to fix Darwin build
Date: Mon, 01 Jul 2024 08:24:14 +0000
Message-ID: <323616.rc1660663963@nixpkgs.nixlore.dev>
In-Reply-To: <323616.rc1660317969@nixpkgs.nixlore.dev>
References: <323616@nixpkgs.nixlore.dev> <323616.rc1660317969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323616#discussion_r1660663963
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -100,6 +103,13 @@ buildPythonPackage {
> [...]
>      setuptools
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    # A shim xcrun executable, to fool upstream's meson.build that we have or
> +    # on a macos with new enough SDK. We don't have the real executable
> +    # available as a real package in Nixpkgs.
> +    (writeShellScriptBin "xcrun" ''
> +      echo "13.3"
> +    '')

> The argument is defined [in the wrapper](https://github.com/NixOS/nixpkgs/blob/staging-next/pkgs/development/tools/xcbuild/wrapper.nix?rgh-link-date=2024-07-01T07%3A17%3A55Z), and you'll see there's an `xcrun = writeTextFile something` just below.

OK great, indeed it is better then my script.
