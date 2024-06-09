From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: make the build reproducible
Date: Sun, 09 Jun 2024 17:14:40 +0000
Message-ID: <318499.rc1632354555@nixpkgs.nixlore.dev>
In-Reply-To: <318499.rc1632296030@nixpkgs.nixlore.dev>
References: <318499@nixpkgs.nixlore.dev> <318499.rc1632296030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318499#discussion_r1632354555
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bootloaders/refind/default.nix b/pkgs/tools/bootloaders/refind/default.nix
> @@ -34,6 +34,9 @@ stdenv.mkDerivation rec {
>    patches = [
>      # Removes hardcoded toolchain for aarch64, allowing successful aarch64 builds.
>      ./0001-toolchain.patch
> +    # Avoid leaking the build timestamp
> +    # https://sourceforge.net/p/refind/code/merge-requests/53/
> +    ./reproducible.patch

Right, so it makes it easier to work with `git am` and rebase all patches in one go. Good to know - though indeed probably not universally necessary.
