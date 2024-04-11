From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chatterino2: build with Qt6
Date: Thu, 11 Apr 2024 17:39:35 +0000
Message-ID: <301301.rc1561382389@nixpkgs.nixlore.dev>
In-Reply-To: <301301.patch.dfc2c8816901@nixpkgs.nixlore.dev>
References: <301301@nixpkgs.nixlore.dev> <301301.patch.dfc2c8816901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301301#discussion_r1561382389
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -10,8 +10,9 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-CQviw5Fw6v5EwjCldAQoJfAIZMWKBfBzUIQZEgW34k0=";
>      fetchSubmodules = true;
>    };
> -  nativeBuildInputs = [ cmake pkg-config wrapQtAppsHook ];
> -  buildInputs = [ qtbase qtsvg qtmultimedia qtimageformats qttools boost openssl libsecret ];
> +  nativeBuildInputs = [ cmake pkg-config qt6.wrapQtAppsHook ];
> +  buildInputs = [ qt6.qtbase qt6.qtsvg qt6.qtimageformats qt6.qttools qt6.qt5compat boost openssl libsecret ];

```suggestion
  buildInputs = [
    qt6.qtbase
    qt6.qtsvg
    qt6.qtimageformats
    qt6.qttools
    qt6.qt5compat
    boost
    openssl
    libsecret
  ] ++ lib.optionals stdenv.isLinux [
    qt6.qtwayland
  ];
```
