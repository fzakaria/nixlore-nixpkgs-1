From: "maxbol" <maxbol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd can't find stdlib headers when run in darwin stdenv
Date: Tue, 02 Sep 2025 08:12:05 +0000
Message-ID: <354768.c3244267854@nixpkgs.nixlore.dev>
In-Reply-To: <354768@nixpkgs.nixlore.dev>
References: <354768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354768#issuecomment-3244267854
X-GitHub-Login: maxbol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>     devShells = forAllSystems (
>       system: let
>         pkgs = nixpkgs.legacyPackages.${system};
>       in {
>         default = pkgs.mkShell {
>           nativeBuildInputs = [
>             pkgs.clang_20
>             pkgs.clang-tools
>             pkgs.lldb
>             pkgs.cmake
>             pkgs.pkg-config
>             pkgs.criterion.dev
>           ];
>         };
>       }
>     );
>   };
> }
> 
> ```

Not sure if related but I put clang-tools in packages, not nativeBuildInputs.
