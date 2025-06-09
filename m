From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Mon, 09 Jun 2025 05:15:17 +0000
Message-ID: <415184.rc2135042686@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.6b27e449f90d@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.6b27e449f90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2135042686
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  preBuild = ''
> +    export SNAPPY_ALWAYS_BUILD_CYOPENGL="True"
> +  '';
> +
> +  postInstall = ''
> +    ${python.interpreter} setup.py build_docs
> +    cp -r $PWD/freedesktop/share $out/
> +    substituteInPlace $out/share/applications/snappy.desktop \

```suggestion
    substituteInPlace freedesktop/share/applications/snappy.desktop\
```
in `postPatch`
