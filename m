From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rockbox-utility: 1.4.1 -> 1.5.1
Date: Tue, 29 Oct 2024 21:17:35 +0000
Message-ID: <352122.rc1821544212@nixpkgs.nixlore.dev>
In-Reply-To: <352122.rc1821317826@nixpkgs.nixlore.dev>
References: <352122@nixpkgs.nixlore.dev> <352122.rc1821317826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352122#discussion_r1821544212
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockbox-utility/package.nix b/pkgs/by-name/ro/rockbox-utility/package.nix
> @@ -1,74 +1,56 @@
> [...]
> -  #     libmkimxboot.a(mkimxboot.c.o):utils/imxtools/sbtools/misc.h:43: first defined here
> -  # TODO: try to remove with 1.5.1 update.
> -  env.NIX_CFLAGS_COMPILE = "-fcommon";
> +  preConfigure = "cd utils";
>  
>    installPhase = ''
> -    runHook preInstall
> +    install -Dm 755 rbutilqt/RockboxUtility -t $out/bin/

> ```suggestion
>     installBin rbutilqt/RockboxUtility
> ```
> 
> And put `installShellFiles` in `nativeBuildInputs`

Ok! What's preInstall for?
