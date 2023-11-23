From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Thu, 23 Nov 2023 17:22:43 +0000
Message-ID: <269452.rc1403623194@nixpkgs.nixlore.dev>
In-Reply-To: <269452.rc1403539722@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev> <269452.rc1403539722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#discussion_r1403623194
X-GitHub-Login: amarshall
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

> I'm not changing to zfsStable to …

:+1: 

> someone has to figure out if 2.2 to 2.1 is possible

Downgrading 2.2 → 2.1 is possible only if pool doesn’t have 2.2-only features. So we couldn’t change existing `zfsStable` to 2.1. But yea, as above we can figure out what to do with zfsStable later.
