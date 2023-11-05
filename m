From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fcitx5: 5.1.1 -> 5.1.5
Date: Sun, 05 Nov 2023 14:38:58 +0000
Message-ID: <265589.rc1382588087@nixpkgs.nixlore.dev>
In-Reply-To: <265589.patch.06eebe5f491d@nixpkgs.nixlore.dev>
References: <265589@nixpkgs.nixlore.dev> <265589.patch.06eebe5f491d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265589#discussion_r1382588087
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
> @@ -9,17 +9,22 @@
> [...]
>  }:
>  
> -mkDerivation rec {
> +let
> +  qt6env = qt6.env "qt-fcitx5-env-${qt6.qtbase.version}" [
> +    qt6.qtbase qt6.qtwayland
> +  ];
> +in mkDerivation rec {

```suggestion
mkDerivation rec {
```
