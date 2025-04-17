From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnviewmp: init at 1.8.8
Date: Thu, 17 Apr 2025 00:50:44 +0000
Message-ID: <399297.rc2048006866@nixpkgs.nixlore.dev>
In-Reply-To: <399297.patch.b3276c62ca31@nixpkgs.nixlore.dev>
References: <399297@nixpkgs.nixlore.dev> <399297.patch.b3276c62ca31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399297#discussion_r2048006866
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xn/xnviewmp/package.nix b/pkgs/by-name/xn/xnviewmp/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  extraPkgs = pkgs: [
> +    pkgs.qt5.qtbase
> +  ];
> +
> +  extraInstallCommands = ''
> +    install -m 444 -D ${desktopEntry}/share/applications/xnviewmp.desktop $out/share/applications/xnviewmp.desktop

instead you should use
```
  nativeBuildInputs = [
    copyDesktopItems
  ];

  desktopItems = [
    (makeDesktopItem {
      # ...
    )
  ];
