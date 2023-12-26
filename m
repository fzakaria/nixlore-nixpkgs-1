From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Tue, 26 Dec 2023 18:42:47 +0000
Message-ID: <276937.c1869712675@nixpkgs.nixlore.dev>
In-Reply-To: <276937@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#issuecomment-1869712675
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried that and doesn't work unfortunately
> 
> ```diff
> diff --git a/pkgs/by-name/bu/buttermanager/package.nix b/pkgs/by-name/bu/buttermanager/package.nix
> index cabcaaf1adc9..b2e8ddab1296 100644
> --- a/pkgs/by-name/bu/buttermanager/package.nix
> +++ b/pkgs/by-name/bu/buttermanager/package.nix
> @@ -2,6 +2,7 @@
>  , fetchFromGitHub
>  , python3
>  , qt5
> +, xorg
>  }:
>  
>  python3.pkgs.buildPythonApplication rec {
> @@ -17,6 +18,11 @@ python3.pkgs.buildPythonApplication rec {
>      hash = "sha256-t3mTiWPweZchegxkMqjggIH3N8iB3rTkjVNRgOs1us4=";
>    };
>  
> +  buildInputs = [
> +    xorg.libxcb
> +    qt5.wrapQtAppsHook
> +  ];
> +
>    propagatedBuildInputs = with python3.pkgs; [
>      pyqt5
>      pyyaml
> @@ -25,14 +31,6 @@ python3.pkgs.buildPythonApplication rec {
>      setuptools
>    ];
>  
> -  # NOTE: Nothing with wrapQtAppsHook worked here and resulted with
> -  # qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
> -  postInstall = ''
> -    mv $out/bin/buttermanager $out/bin/buttermanager-unwrapped
> -    makeWrapper $out/bin/buttermanager-unwrapped $out/bin/buttermanager \
> -      --set QT_QPA_PLATFORM_PLUGIN_PATH "${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins/platforms"
> -  '';
> -
>    meta = with lib; {
>      description = "Btrfs tool for managing snapshots, balancing filesystems and upgrading the system safetly";
>      homepage = "https://github.com/egara/buttermanager";
> ```
> 
> I still get this when trying to run
> 
> ```
> $ ./result/bin/buttermanager
> qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> 
> zsh: IOT instruction (core dumped)  ./result/bin/buttermanager
> 
> $ ./result/bin/.buttermanager-wrapped
> qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> 
> zsh: IOT instruction (core dumped)  ./result/bin/.buttermanager-wrapped
> ```

Sad, it worked for me on KDE Plasma X11 though.
