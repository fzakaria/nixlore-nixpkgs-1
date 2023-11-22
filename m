From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral-gui: fix crash on wayland by using `qtwayland` and `qt6.callPackage`
Date: Wed, 22 Nov 2023 21:38:31 +0000
Message-ID: <268978.rc1402736398@nixpkgs.nixlore.dev>
In-Reply-To: <268978.rc1401426275@nixpkgs.nixlore.dev>
References: <268978@nixpkgs.nixlore.dev> <268978.rc1401426275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268978#discussion_r1402736398
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/maestral-qt/default.nix b/pkgs/applications/networking/maestral-qt/default.nix
> @@ -28,6 +29,7 @@ python3.pkgs.buildPythonApplication rec {
>    ];
>  
>    buildInputs = [
> +    qtwayland
>      qt6.qtbase
>      qt6.qtsvg  # Needed for the systray icon

There are some minor differences between qt5 and qt6 modules, but mostly the derivation can be shared. And yes all the modules are brought into the scope by qt{5,6}.callPackage.
