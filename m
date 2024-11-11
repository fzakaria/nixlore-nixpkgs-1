From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceptre: move to by-name; add license field; cleanup; update to 0-unstable-2024-8-26
Date: Mon, 11 Nov 2024 14:00:03 +0000
Message-ID: <325113.rc1836716848@nixpkgs.nixlore.dev>
In-Reply-To: <325113.patch.43f4d40e99b8@nixpkgs.nixlore.dev>
References: <325113@nixpkgs.nixlore.dev> <325113.patch.43f4d40e99b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325113#discussion_r1836716848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceptre/package.nix b/pkgs/by-name/ce/ceptre/package.nix
> @@ -1,29 +1,39 @@
> [...]
>      homepage = "https://github.com/chrisamaphone/interactive-lp";
> -    maintainers = with maintainers; [ pSub ];
> -    platforms = platforms.unix;
> +    maintainers = with lib.maintainers; [
> +      NotAShelf
> +      pSub
> +    ];
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.unix;
    license = lib.licenses.unfree;
```
