From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Thu, 12 Sep 2024 14:03:03 +0000
Message-ID: <336801.rc1756940298@nixpkgs.nixlore.dev>
In-Reply-To: <336801.rc1730350543@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev> <336801.rc1730350543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#discussion_r1756940298
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    dontUnpack = true;
> +    installPhase = ''
> +      mkdir -p $out/include $out/lib
> +      cp -r ${MacOSX-SDK}/usr/include/ffi $out/include/
> +      cp -r ${MacOSX-SDK}/usr/lib/libffi.* $out/lib/
> +    '';
> +  };
> +  commonPreBuildDarwinMinVersion = ''

I basically merged into a single postPatch, but I expect this to be reworked in future
