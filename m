From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.scipy: attempt to fix Darwin build
Date: Sun, 30 Jun 2024 16:33:35 +0000
Message-ID: <323616.rc1660213562@nixpkgs.nixlore.dev>
In-Reply-To: <323616.patch.bfeaaa19d7f8@nixpkgs.nixlore.dev>
References: <323616@nixpkgs.nixlore.dev> <323616.patch.bfeaaa19d7f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323616#discussion_r1660213562
X-GitHub-Login: vcunat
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

Why is this not conditioned by `stdenv.isDarwin`?
