From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silence the noBrokenSymlinks during lldb build
Date: Sun, 09 Feb 2025 16:48:40 +0000
Message-ID: <380669.rc1948147688@nixpkgs.nixlore.dev>
In-Reply-To: <380669.patch.cefebda972d4@nixpkgs.nixlore.dev>
References: <380669@nixpkgs.nixlore.dev> <380669.patch.cefebda972d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380669#discussion_r1948147688
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb.nix b/pkgs/development/compilers/llvm/common/lldb.nix
> @@ -149,6 +149,11 @@ stdenv.mkDerivation (rec {
>      ln -s $out/bin/*${if lib.versionAtLeast release_version "18" then vscodeExt.name else "-vscode"} $out/share/vscode/extensions/llvm-org.${vscodeExt.name}-${vscodeExt.version}/bin
>    '';
>  
> +  fixupPhase = ''
> +    # fix noBrokenSymlinks ERROR
> +    rm -v -f $out/lib/python3.12/site-packages/lldb/lldb-argdumper
> +  '';
> +

this will not work given that the symlink is in `$lib` not `$out` but it points to a binary in `$out` so just removing it seems wrong. also it is removing a non-broken link on darwin so that seems like a regression.

also using `fixupPhase` is not correct. should be `postInstall` but as previously mentioned this seems like the wrong fix.

https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2646357472 seems like a better fix.
