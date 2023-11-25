From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: run patchShebangs on the configure script when it's a file
Date: Sat, 25 Nov 2023 16:16:34 +0000
Message-ID: <265738.rc1405159794@nixpkgs.nixlore.dev>
In-Reply-To: <265738.patch.e68001550de9@nixpkgs.nixlore.dev>
References: <265738@nixpkgs.nixlore.dev> <265738.patch.e68001550de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265738#discussion_r1405159794
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1273,6 +1273,10 @@ configurePhase() {
>                  prependToVar configureFlags --disable-static
>              fi
>          fi
> +
> +        if [ -z "${dontPatchShebangsInConfigure:-}" ]; then

Changed to be more specific
