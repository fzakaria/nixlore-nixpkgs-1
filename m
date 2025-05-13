From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] app2unit: init at 0-unstable-2025-05-09
Date: Tue, 13 May 2025 13:03:34 +0000
Message-ID: <406279.rc2086777957@nixpkgs.nixlore.dev>
In-Reply-To: <406279.rc2083636937@nixpkgs.nixlore.dev>
References: <406279@nixpkgs.nixlore.dev> <406279.rc2083636937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406279#discussion_r2086777957
X-GitHub-Login: fxzzi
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

patchShebangs does not seem to detect and replace `#!/bin/dash`.

Even tried manually like so:

```nix
  dontPatchShebangs = true;
  postFixup = ''
    substituteInPlace $out/bin/app2unit \
      --replace-fail '#!/bin/sh' '#!/bin/dash'
    patchShebangs $out/bin/app2unit
  '';
```

Works perfectly with the original implementation, and thats also the same method as xdg-terminal-exec
