From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin stdenv fixes needed for llvm_19
Date: Sun, 03 Nov 2024 02:04:23 +0000
Message-ID: <353229.rc1826887709@nixpkgs.nixlore.dev>
In-Reply-To: <353229.rc1826885185@nixpkgs.nixlore.dev>
References: <353229@nixpkgs.nixlore.dev> <353229.rc1826885185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353229#discussion_r1826887709
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
> @@ -22,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
>    # cgit) that are needed here should be included directly in Nixpkgs as
>    # files.
>    patches = [
> +    # https://github.com/libffi/libffi/pull/857
> +    # function label needs to come before .cfi_startproc
> +    ./label-before-cfi_startproc.patch

Whoops, sorry… since most of the comment was omitted I didn’t even notice it.
