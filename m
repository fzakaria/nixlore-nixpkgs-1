From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sile:_0.15.6_=E2=86=92_0.15.7?=
Date: Thu, 28 Nov 2024 17:40:15 +0000
Message-ID: <359303.rc1862541290@nixpkgs.nixlore.dev>
In-Reply-To: <359303.rc1861272428@nixpkgs.nixlore.dev>
References: <359303@nixpkgs.nixlore.dev> <359303.rc1861272428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359303#discussion_r1862541290
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
> @@ -115,6 +115,9 @@ stdenv.mkDerivation (finalAttrs: {
>        ps:
>        with ps;
>        [
> +        # used for module detection, also recommended at runtime for 3rd party module installation
> +        luarocks

There was no real issue with using `luajit` by default. It is now implemented. The only slight drawback is that you have to edit the too large `all-packages.nix` file, a file we try to avoid editing as much as possible.

I didn't change the `lua` argument in the top of the expression to `luajit` to keep the current function arguments the same.
