From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sat, 03 Aug 2024 08:03:46 +0000
Message-ID: <331491.rc1702609742@nixpkgs.nixlore.dev>
In-Reply-To: <331491.rc1702330657@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.rc1702330657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1702609742
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''
> +      mkdir -p $out/Applications
> +      cp -r ./material_maker.app $out/Applications
> +    ''
> +    + ''
> +      runHook postInstall
> +    '';

> Seems definitely better than using lib exec for sure though shouldn't it all be in the lib optional isLinux bc for Darwin everything is put in the .app/ correct me if I am wrong. Maybe see the aur for inspiration https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=material-maker-bin

Yes, you are right, I forgot `isLinux` in the second block!

> Why are you querying meta.inputsToInstall but you've not added it ? and what is the point of the `or []` should add `and stdenv.isLinux` ?

Also here, I forgot `IsLinux`. 
The `or [ ]` is needed if `outputsToInstall` is not defined (as by default it will install only the "out" output).
Probably you are right and it's better to specify `meta.outputsToInstall = [ "out" ];` and drop `or [ ]`.

(it's my first time tinkering with multiple outputs, feel free to drop the idea if you are not sure it's a good one!)
