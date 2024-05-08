From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua51Packages.nfd: fix module not loading
Date: Wed, 08 May 2024 23:03:36 +0000
Message-ID: <309026.rc1594790714@nixpkgs.nixlore.dev>
In-Reply-To: <309026.patch.8710830e8167@nixpkgs.nixlore.dev>
References: <309026@nixpkgs.nixlore.dev> <309026.patch.8710830e8167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309026#discussion_r1594790714
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/nfd/default.nix b/pkgs/development/lua-modules/nfd/default.nix
> @@ -22,15 +21,22 @@ buildLuarocksPackage {
> [...]
>  
> -  fixupPhase = ''
> +  postInstall = ''
>      find $out -name nfd_zenity.so -execdir mv {} nfd.so \;
>    '';
>  
> +  doInstallCheck = true;
> +  installCheckInputs = [ lua51Packages.busted ];

use `lua.pkgs.busted` instead since this will mix a 5.1 version when installing lua_52.pkkgs.nfd
