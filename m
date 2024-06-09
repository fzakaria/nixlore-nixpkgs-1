From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: make the build reproducible
Date: Sun, 09 Jun 2024 13:42:26 +0000
Message-ID: <318499.rc1632298695@nixpkgs.nixlore.dev>
In-Reply-To: <318499.rc1632296030@nixpkgs.nixlore.dev>
References: <318499@nixpkgs.nixlore.dev> <318499.rc1632296030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318499#discussion_r1632298695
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

Ah, sorry, I had merged already but am happy to follow up.

Is the number prefix really useful? The ordering is already specified by the list of patches, having the ordering in the filenames as well just seems to make things messy when patches are added or removed later. On the other hand, indeed it seems somewhat common: about 500 of the 3700 patches in nixpkgs seem to be numbered that way.
