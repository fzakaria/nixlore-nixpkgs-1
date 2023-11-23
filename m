From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Thu, 23 Nov 2023 15:55:29 +0000
Message-ID: <269452.rc1403553919@nixpkgs.nixlore.dev>
In-Reply-To: <269452.rc1403539722@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev> <269452.rc1403539722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#discussion_r1403553919
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
> @@ -193,6 +196,10 @@ let
>  
>  in {
>  
> +  superstable = makeZfsTest "superstable" {
> +    zfsSuffix = "SuperStable";
> +  };

> It has a better "stability" property than the average property

But is this something that upstream gives? Otherwise we are just inventing names.

We could call this `oldstable` (because at least it is descriptive of what it does) or something else and add something like this to the `meta.longDescription`:

> This is the old stable version known to work with LTS kernels and avoids some of the possible data corruption issues that may be introduced in more recent releases.

But that is just my 2 cents, I don't use ZFS at all.
