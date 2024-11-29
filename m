From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent-enhanced: 4.6.7.10 -> 5.0.2.10; add nox variant
Date: Fri, 29 Nov 2024 02:50:10 +0000
Message-ID: <358112.rc1862866678@nixpkgs.nixlore.dev>
In-Reply-To: <358112.rc1855451701@nixpkgs.nixlore.dev>
References: <358112@nixpkgs.nixlore.dev> <358112.rc1855451701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358112#discussion_r1862866678
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15462,6 +15462,8 @@ with pkgs;
>    };
>    qbittorrent-nox = qbittorrent.override { guiSupport = false; };
>  
> +  qbittorrent-enhanced-nox = callPackage ../by-name/qb/qbittorrent-enhanced/package.nix { guiSupport = false; };

`.override` should also work.

But I wonder what's the different between `.override` and `callPackage .. { }`, is it related to package splicing?

I've seen quite a lot of `callPackage ../by-name` usages:

```
$ grep -F 'callPackage ../by-name' pkgs/top-level/all-packages.nix | wc -l
147
```

But `.override` with packages from `by-name` can not be easily counted.
