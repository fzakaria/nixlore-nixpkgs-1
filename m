From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral-gui: fix crash on wayland by using `qtwayland` and `qt6.callPackage`
Date: Wed, 22 Nov 2023 21:39:26 +0000
Message-ID: <268978.rc1402736999@nixpkgs.nixlore.dev>
In-Reply-To: <268978.rc1401426275@nixpkgs.nixlore.dev>
References: <268978@nixpkgs.nixlore.dev> <268978.rc1401426275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268978#discussion_r1402736999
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

Oh and you need to fix the parameters too, replacing `qt6` with the actually used components, squash the commits after everything.
