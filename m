From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: make the build reproducible
Date: Sun, 09 Jun 2024 20:21:34 +0000
Message-ID: <318499.rc1632385144@nixpkgs.nixlore.dev>
In-Reply-To: <318499.rc1632296030@nixpkgs.nixlore.dev>
References: <318499@nixpkgs.nixlore.dev> <318499.rc1632296030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318499#discussion_r1632385144
X-GitHub-Login: samueldr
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

We should prefer `git format-patch` patches all the time. Not for the filename, but for the additional metadata in its header, and tracking authorship information.
