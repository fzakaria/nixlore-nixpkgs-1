From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: make the build reproducible
Date: Sun, 09 Jun 2024 14:11:52 +0000
Message-ID: <318499.rc1632309794@nixpkgs.nixlore.dev>
In-Reply-To: <318499.rc1632296030@nixpkgs.nixlore.dev>
References: <318499@nixpkgs.nixlore.dev> <318499.rc1632296030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318499#discussion_r1632309794
X-GitHub-Login: SuperSandro2000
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

If you have a large patch set which might change the same line in multiple patches this would be required to make them easy to rebase. See systemd. But I think we mostly don't care to much at this point.
