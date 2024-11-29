From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent-enhanced: 4.6.7.10 -> 5.0.2.10; add nox variant
Date: Fri, 29 Nov 2024 02:29:16 +0000
Message-ID: <358112.rc1862853964@nixpkgs.nixlore.dev>
In-Reply-To: <358112.patch.612f8258d728@nixpkgs.nixlore.dev>
References: <358112@nixpkgs.nixlore.dev> <358112.patch.612f8258d728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358112#discussion_r1862853964
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
> @@ -1,48 +1,95 @@
> [...]
> +    license = with lib.licenses; [
> +      gpl2Only
> +      gpl3Only
> +    ];
>      maintainers = with lib.maintainers; [ ByteSudoer ];
> -    mainProgram = "qBittorrent-enhanced";
> -    platforms = lib.platforms.linux;
> +    mainProgram = "qbittorrent-enhanced" + lib.optionalString (!guiSupport) "-nox";

```suggestion
    mainProgram = "qbittorrent" + lib.optionalString (!guiSupport) "-nox";
```

`qbittorrent-enhanced` is wrong, the binary is `qbittorrent`:

```
$ nix path-info n#qbittorrent-enhanced
/nix/store/pi4kr9d849s5lq26y7shjlb9g0spllpa-qbittorrent-enhanced-4.6.7.10
$ls /nix/store/pi4kr9d849s5lq26y7shjlb9g0spllpa-qbittorrent-enhanced-4.6.7.10/bin/                                                  
qbittorrent
```

Since qbittorrent-enhanced is a drop-in replacement, I think it's fine to keep the binary the same as qbittorrent.

This will prevent nix-env to install both qbittorrent and qbittorrent-enhanced (can not link same binary in $PATH), for good reason.

I assume qbittorrent-enhanced will use the same data and config dir as qbittorrent, if user run both of them at the same time, it may cause problems.
