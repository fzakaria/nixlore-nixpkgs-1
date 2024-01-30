From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizincide: 2.5.5 -> 2.8.2
Date: Tue, 30 Jan 2024 12:33:29 +0000
Message-ID: <284990.rc1471135409@nixpkgs.nixlore.dev>
In-Reply-To: <284990.patch.b2c07d4a3487@nixpkgs.nixlore.dev>
References: <284990@nixpkgs.nixlore.dev> <284990.patch.b2c07d4a3487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284990#discussion_r1471135409
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
> @@ -12,15 +12,16 @@ mkDerivation rec {
> [...]
>    sourceRoot = "${src.name}/MiniZincIDE";
>  
>    dontWrapQtApps = true;
>  
> +  executableLoc = if stdenv.isDarwin then "$out/bin/MiniZincIDE.app/Contents/MacOS/MiniZincIDE" else "$out/bin/MiniZincIDE";
>    postInstall = ''
> -    wrapProgram $out/bin/MiniZincIDE --prefix PATH ":" ${lib.makeBinPath [ minizinc ]}
> +    wrapProgram ${executableLoc} --prefix PATH ":" ${lib.makeBinPath [ minizinc ]} --set QT_QPA_PLATFORM_PLUGIN_PATH "${lib.makeBinPath [ qt6.qtbase ]}/../lib/qt-6/plugins/platforms"

```suggestion
    wrapProgram ${executableLoc} \
      --prefix PATH ":" ${lib.makeBinPath [ minizinc ]} \
      --set QT_QPA_PLATFORM_PLUGIN_PATH "${qt6.qtbase}/lib/qt-6/plugins/platforms"
```
