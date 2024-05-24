From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] e2fsprogs: 1.47.0 -> 1.47.1
Date: Fri, 24 May 2024 08:41:41 +0000
Message-ID: <313657.rc1613101718@nixpkgs.nixlore.dev>
In-Reply-To: <313657.patch.35cdb4894217@nixpkgs.nixlore.dev>
References: <313657@nixpkgs.nixlore.dev> <313657.patch.35cdb4894217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313657#discussion_r1613101718
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
> @@ -17,6 +17,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-DkCgaKJsKWnLAqlbqf74iNemNW4/RX/5KtJHfQhzVng=";
>    };
>  
> +  patches = [
> +    # backport fix build with e2fsprogs 1.47.1
> +    (fetchpatch {
> +      url = "https://github.com/kdave/btrfs-progs/commit/bcb887a4de2c56426a7a7de8d440b6ad75579f10.patch";

Let's put this commit first, for bisectability?
