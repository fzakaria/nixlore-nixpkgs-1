From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pex: 2.29.0 -> 2.33.1
Date: Mon, 17 Feb 2025 14:10:14 +0000
Message-ID: <382697.rc1958304030@nixpkgs.nixlore.dev>
In-Reply-To: <382697.rc1958300195@nixpkgs.nixlore.dev>
References: <382697@nixpkgs.nixlore.dev> <382697.rc1958300195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382697#discussion_r1958304030
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
> @@ -2,25 +2,56 @@
> [...]
>  
> -  build-system = [ hatchling ];
> +  preBuild = ''
> +    mkdir -p pex/windows/stubs
> +    cp ${uv-trampoline.aarch64-gui} pex/windows/stubs/uv-trampoline-aarch64-gui.exe
> +    cp ${uv-trampoline.aarch64-console} pex/windows/stubs/uv-trampoline-aarch64-console.exe
> +    cp ${uv-trampoline.x86_64-gui} pex/windows/stubs/uv-trampoline-x86_64-gui.exe
> +    cp ${uv-trampoline.x86_64-console} pex/windows/stubs/uv-trampoline-x86_64-console.exe

The necessity of these exe's was confirmed upstream by https://github.com/pex-tool/pex/issues/2687#issuecomment-2661663176
