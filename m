From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] mesa: default to Apple libGL on Darwin
Date: Wed, 19 Jun 2024 13:24:03 +0000
Message-ID: <290421.rc1646198717@nixpkgs.nixlore.dev>
In-Reply-To: <290421.patch.eb5462aed2f6@nixpkgs.nixlore.dev>
References: <290421@nixpkgs.nixlore.dev> <290421.patch.eb5462aed2f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290421#discussion_r1646198717
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/stubs.nix b/pkgs/development/libraries/mesa/stubs.nix
> @@ -1,50 +1,37 @@
> [...]
>  
> -    mkdir -p $dev/lib/pkgconfig $dev/nix-support
> +    echo ${OpenGL} >> $out/nix-support/propagated-build-inputs
>      echo "$out" > $dev/nix-support/propagated-build-inputs
> -    ln -s ${mesa.dev}/include $dev/include
> +
> +    mkdir -p $out/lib
> +    ln -s ${OpenGL}/Library/Frameworks/OpenGL.framework/OpenGL.tbd $out/lib/libGL.tbd

From @reckenrode [on Matrix](https://matrix.to/#/!lheuhImcToQZYTQTuI:nixos.org/$XF4ope_PPZa-F1LWhhAkleN27fyXj6qAJSgfxvV9h8M?via=nixos.org&via=matrix.org&via=nixos.dev):

> Speaking of which, the Mesa libGL stuff should export the actual libGL.tbd not OpenGL.tbd. The latter also reeexports libGLU. I don’t know what kind of problems that could cause for apps thinking they can also link Mesa’s libGLU.
> …
> Correct. Under `OpenGL.framework/Versions/Current/Libraries` is `libGL.tbd` that exports only the OpenGL symbols.
