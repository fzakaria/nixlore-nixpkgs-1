From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-games: init at 1.10.2
Date: Tue, 09 Apr 2024 16:28:01 +0000
Message-ID: <301397.c2045609729@nixpkgs.nixlore.dev>
In-Reply-To: <301397@nixpkgs.nixlore.dev>
References: <301397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301397#issuecomment-2045609729
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>   # Get rofi version from justfile to ensure abi compatibility
>   preBuild = ''
>     export RUSTFLAGS+="$(${lib.getExe just} --evaluate RUSTFLAGS)"
>   '';
> 
>   nativeBuildInputs = [
>     pkg-config
>     rofi
>   ];
> ```
> 
> Isn't pretty, though... You can also use just to control the build process.

Thanks, I'll push a commit shortly which just uses `just` and patches the `justfile`. Good to know you can do `--evaluate`.
