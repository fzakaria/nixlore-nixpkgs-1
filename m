From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.scipy: attempt to fix Darwin build
Date: Sun, 30 Jun 2024 20:24:49 +0000
Message-ID: <323616.rc1660290854@nixpkgs.nixlore.dev>
In-Reply-To: <323616.rc1660213562@nixpkgs.nixlore.dev>
References: <323616@nixpkgs.nixlore.dev> <323616.rc1660213562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323616#discussion_r1660290854
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -100,6 +104,12 @@ buildPythonPackage {
> [...]
>      wheel
>      setuptools
> +    # A shim xcrun executable, to fool upstream's meson.build that we have or
> +    # on a macos with new enough SDK. We don't have the real executable
> +    # available as a real package in Nixpkgs.
> +    (writeShellScriptBin "xcrun" ''
> +      echo "13.3"
> +    '')

> Why is this not conditioned by `stdenv.isDarwin`?

Hmm I was thinking about it, but it doesn't hurt at all to put it in the Linux build as well, as this executable is not even being run on a Linux build. If you find a good choice to condition this I won't mind to, it will make the diff a bit more ugly due to the `nixfmt` requirement...
