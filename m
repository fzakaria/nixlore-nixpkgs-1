From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: "KDE6" prep, part 1
Date: Sat, 02 Dec 2023 23:22:52 +0000
Message-ID: <271444.rc1412894573@nixpkgs.nixlore.dev>
In-Reply-To: <271444.r1760990745@nixpkgs.nixlore.dev>
References: <271444@nixpkgs.nixlore.dev> <271444.r1760990745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271444#discussion_r1412894573
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/discover.nix b/pkgs/desktops/plasma-5/discover.nix
> @@ -29,10 +29,19 @@
> [...]
>  
>  mkDerivation {
>    pname = "discover";
> +
> +  patches = [
> +    # patch to fix build with Appstream 1.0
> +    (fetchpatch {
> +      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/discover/-/raw/main/appstream-1.0.patch";

[Pretty involved patch](https://gitlab.archlinux.org/archlinux/packaging/packages/discover/-/raw/main/appstream-1.0.patch).

I'd pin this against a commit. 

https://gitlab.archlinux.org/archlinux/packaging/packages/discover/-/raw/73ef34186ee7b0f27246526953f623073055a293/appstream-1.0.patch
