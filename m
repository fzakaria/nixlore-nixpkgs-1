From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizincide: 2.5.5 -> 2.8.2
Date: Tue, 30 Jan 2024 12:40:43 +0000
Message-ID: <284990.rc1471143980@nixpkgs.nixlore.dev>
In-Reply-To: <284990.patch.b2c07d4a3487@nixpkgs.nixlore.dev>
References: <284990@nixpkgs.nixlore.dev> <284990.patch.b2c07d4a3487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284990#discussion_r1471143980
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
> @@ -1,26 +1,29 @@
> [...]
> +  nativeBuildInputs = [ qt6.qmake makeWrapper ];
> +  buildInputs = [ qt6.qtbase qt6.qtwebsockets ] ++ lib.optionals stdenv.isDarwin [ Cocoa ];
>  
>    sourceRoot = "${src.name}/MiniZincIDE";
>  
>    dontWrapQtApps = true;
>  
> +  executableLoc = if stdenv.isDarwin then "$out/bin/MiniZincIDE.app/Contents/MacOS/MiniZincIDE" else "$out/bin/MiniZincIDE";

Please put `executableLoc` in `let ... in` before `stdenv.mkDerivation` to avoid introducing an unneeded environment variable.

(Also, it would be nice to move `$out/bin/MiniZincIDE.app` to `$out/Applications/MiniZincIDE.app` in `postInstall`)
