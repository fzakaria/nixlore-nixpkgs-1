From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silence the noBrokenSymlinks during lldb build
Date: Sun, 09 Feb 2025 17:07:36 +0000
Message-ID: <380669.rc1948150931@nixpkgs.nixlore.dev>
In-Reply-To: <380669.rc1948147688@nixpkgs.nixlore.dev>
References: <380669@nixpkgs.nixlore.dev> <380669.rc1948147688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380669#discussion_r1948150931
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

> I appreciate the feedback. I was able to build on aarch64-linux, and not prior to this commit. But maybe I did something else wrong (very new to NixOS).

you clobbered `fixupPhase` which I think is what is calling the broken symlink hook -- thus just doing `fixupPhase = "";` would also make the build succeed but we kind of want `fixupPhase` to not get clobbered.
