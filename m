From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new-lg4ff: enable ffb_leds
Date: Sun, 08 Dec 2024 04:57:16 +0000
Message-ID: <363061.rc1874614540@nixpkgs.nixlore.dev>
In-Reply-To: <363061.patch.592882596f89@nixpkgs.nixlore.dev>
References: <363061@nixpkgs.nixlore.dev> <363061.patch.592882596f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363061#discussion_r1874614540
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/new-lg4ff/default.nix b/pkgs/os-specific/linux/new-lg4ff/default.nix
> @@ -13,6 +13,10 @@ stdenv.mkDerivation {
>  
>    preBuild = ''
>      substituteInPlace Makefile --replace-fail "modules_install" "INSTALL_MOD_PATH=$out modules_install"
> +    substituteInPlace hid-lg4ff.c --replace-fail "#include \"hid-ids.h\"" "
> +    #include \"hid-ids.h\"
> +    #define CONFIG_LEDS_CLASS 1
> +    "

Is there a better way of doing this? 
I'd prefer to not patch the code, but I couldn't find anyway to set the flag.
The module doesn't have a kconfig file. we can add it if the `kernel.moduleBuildDependencies` supports getting configs from it.
