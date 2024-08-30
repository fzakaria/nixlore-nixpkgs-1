From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox4: init at 4.0beta9
Date: Fri, 30 Aug 2024 20:06:53 +0000
Message-ID: <338351.rc1739369929@nixpkgs.nixlore.dev>
In-Reply-To: <338351.patch.6b57adbbea01@nixpkgs.nixlore.dev>
References: <338351@nixpkgs.nixlore.dev> <338351.patch.6b57adbbea01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338351#discussion_r1739369929
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    xorg.xcbutilimage
> +    xorg.xcbutilkeysyms
> +    xorg.xcbutilrenderutil
> +    xorg.xcbutilwm
> +    zlib
> +  ];
> +
> +  installPhase = ''

Maybe add a wrapper around the `WinBox` binary for migrating saved devices over? The announcement mentiones this script:

```shell
cp ~/.wine/drive_c/users/$USER/Application\ Data/Mikrotik/Winbox/Addresses.cdb ~/.local/share/MikroTik/WinBox
```
