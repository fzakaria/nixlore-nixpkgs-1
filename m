From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {opentabletdriver,libinput}: Install quirks
Date: Fri, 09 May 2025 22:49:49 +0000
Message-ID: <405409.rc2082585399@nixpkgs.nixlore.dev>
In-Reply-To: <405409.rc2080791849@nixpkgs.nixlore.dev>
References: <405409@nixpkgs.nixlore.dev> <405409.rc2080791849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405409#discussion_r2082585399
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/libinput.nix b/nixos/modules/services/hardware/libinput.nix
> @@ -435,7 +435,10 @@ in
>  
>      services.xserver.modules = [ pkgs.xorg.xf86inputlibinput ];
>  
> -    environment.systemPackages = [ pkgs.xorg.xf86inputlibinput ];
> +    environment.systemPackages = [
> +      pkgs.xorg.xf86inputlibinput
> +      pkgs.libinput.out

> ```
> environment.etc."libinput/30-vendor-opentabletdriver.quirks".source = "${pkgs.opentabletdriver}/share/libinput/30-vendor-opentabletdriver.quirks";
> ```

I believe the only quirk dir it checks without this patch is the one in its package dir inside the store (/nix/store/somehash-libinput-ver/share/libinput), the only quirk file it loads from /etc/libinput is a 'local-overrides.quirks' if it exists which I don't think would be appropriate to overwrite.
