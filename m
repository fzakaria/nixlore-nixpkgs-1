From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pineflash: init at 0.5.5
Date: Wed, 22 Jan 2025 17:26:17 +0000
Message-ID: <369458.rc1925703022@nixpkgs.nixlore.dev>
In-Reply-To: <369458.patch.06489c0fa2b6@nixpkgs.nixlore.dev>
References: <369458@nixpkgs.nixlore.dev> <369458.patch.06489c0fa2b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369458#discussion_r1925703022
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pineflash/package.nix b/pkgs/by-name/pi/pineflash/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    substituteInPlace src/submodules/flash.rs \
> +      --replace-fail 'let blisppath = "blisp";' 'let blisppath = "${blisp}/bin/blisp";' \
> +      --replace-fail 'let dfupath = "dfu-util";' 'let dfupath = "${dfu-util}/bin/dfu-util";'
> +    # Darwin
> +    substituteInPlace src/submodules/flash.rs \
> +      --replace-fail 'Command::new("blisp")' 'Command::new("${blisp}/bin/blisp")' \
> +      --replace-fail 'Command::new("dfu-util")' 'Command::new("${dfu-util}/bin/dfu-util")'
> +  '';

```suggestion
  postPatch = 
    lib.optionalString stdenv.hostPlatform.isLinux ''
      substituteInPlace src/submodules/flash.rs \
        --replace-fail 'let blisppath = "blisp";' 'let blisppath = "${lib.getExe blisp}";' \
        --replace-fail 'let dfupath = "dfu-util";' 'let dfupath = "${lib.getExe dfu-util}";'
    ''
    + lib.optionalString stdenv.hostPlatform.isDarwin ''
      substituteInPlace src/submodules/flash.rs \
        --replace-fail 'Command::new("blisp")' 'Command::new("${lib.getExe blisp}")' \
        --replace-fail 'Command::new("dfu-util")' 'Command::new("${lib.getExe dfu-util}")'
    '';
```
