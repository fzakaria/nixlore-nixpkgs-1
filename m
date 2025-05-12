From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] app2unit: init at 0-unstable-2025-05-09
Date: Mon, 12 May 2025 07:19:13 +0000
Message-ID: <406279.rc2083992906@nixpkgs.nixlore.dev>
In-Reply-To: <406279.rc2083636937@nixpkgs.nixlore.dev>
References: <406279@nixpkgs.nixlore.dev> <406279.rc2083636937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406279#discussion_r2083992906
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/app2unit/package.nix b/pkgs/by-name/ap/app2unit/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    install -Dt $out/bin app2unit
> +    ln -s $out/bin/app2unit $out/bin/app2unit-open
> +  '';
> +
> +  dontPatchShebangs = true;
> +  postFixup = ''
> +    substituteInPlace $out/bin/app2unit \
> +      --replace-fail '#!/bin/sh' '#!${lib.getExe dash}'

`patchShebangs` is used to avoid manually repairing any shebang, so using `patchShebangs .` would replace
all found `#!/bin/sh` to `#!/nix/store/<hash>-some-bash/bin/sh` (iirc bash is chosen due to specific bash-ism in nixpkgs)
