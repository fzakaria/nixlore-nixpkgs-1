From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: make the build reproducible
Date: Mon, 10 Jun 2024 00:28:42 +0000
Message-ID: <318499.rc1632442419@nixpkgs.nixlore.dev>
In-Reply-To: <318499.rc1632296030@nixpkgs.nixlore.dev>
References: <318499@nixpkgs.nixlore.dev> <318499.rc1632296030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318499#discussion_r1632442419
X-GitHub-Login: AndersonTorres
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

My main concern with the numbering and the name is that patches are meant to be applied in sequence. (Sometimes patches can be applied unordered, but sometimes not.)
(Except maybe in Pijul, but I digress.)

Yes, lists in Nix are positional, but since sometimes the patch can be useful outside Nixpkgs - by a question of principle:  we pick patches from other distros, and they can pick patches from us - it is a good idea to put an order on the patches.

P.S.: git-format-patch can be used outside git? Sometimes the patch comes from other VCSes...
