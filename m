From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Tue, 14 May 2024 13:58:35 +0000
Message-ID: <311156.rc1600095609@nixpkgs.nixlore.dev>
In-Reply-To: <311156.patch.0e17d6807174@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.patch.0e17d6807174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1600095609
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cgroup-utils/default.nix b/pkgs/development/python-modules/cgroup-utils/default.nix
> @@ -1,30 +1,34 @@
> [...]
>      description = "Utility tools for control groups of Linux";
>      mainProgram = "cgutil";
> -    maintainers = with maintainers; [ layus ];
> -    platforms = platforms.linux;
> -    license = licenses.gpl2;
> +    maintainers = with lib.maintainers; [ layus ];
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Plus;
```
https://github.com/peo3/cgroup-utils/blob/02fdd3a927b62c09a0689d1633a148f77a4df427/cgutils/cgroup.py#L2-L4
