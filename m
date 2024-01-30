From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizincide: 2.5.5 -> 2.8.2
Date: Tue, 30 Jan 2024 13:15:53 +0000
Message-ID: <284990.rc1471188845@nixpkgs.nixlore.dev>
In-Reply-To: <284990.patch.b2c07d4a3487@nixpkgs.nixlore.dev>
References: <284990@nixpkgs.nixlore.dev> <284990.patch.b2c07d4a3487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284990#discussion_r1471188845
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
> @@ -1,26 +1,33 @@
> [...]
>  
>    postInstall = ''
> -    wrapProgram $out/bin/MiniZincIDE --prefix PATH ":" ${lib.makeBinPath [ minizinc ]}
> +    wrapProgram ${executableLoc} \
> +      --prefix PATH ":" ${lib.makeBinPath [ minizinc ]} \
> +      --set QT_QPA_PLATFORM_PLUGIN_PATH "${qtbase}/lib/qt-6/plugins/platforms"
> +  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mv $out/bin/MiniZincIDE.app $out/Applications/

This might not work, since `$out/Applications/` has not been created before. Also, please put this before `wrapProgram`.
