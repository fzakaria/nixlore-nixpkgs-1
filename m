From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-static: init
Date: Sat, 14 Sep 2024 09:41:40 +0000
Message-ID: <341780.rc1759706509@nixpkgs.nixlore.dev>
In-Reply-To: <341780.rc1759705146@nixpkgs.nixlore.dev>
References: <341780@nixpkgs.nixlore.dev> <341780.rc1759705146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341780#discussion_r1759706509
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
> @@ -401,7 +401,7 @@ rec {
>      extraCommands = ''
>        # This removes sharing of busybox and is not recommended. We do this
>        # to make the example suitable as a test case with working binaries.
> -      cp -r ${pkgs.pkgsStatic.busybox}/* .
> +      cp -r ${pkgs.busybox-static}/* .

So the difference here is, that the binaries are linked against glibc instead of musl - and that makes them have references to glibc in the nix store. Since the files are manually copied, it won't copy all those dependencies - but will the binary work?
