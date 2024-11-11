From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twig-language-server: init at 0.5.1
Date: Mon, 11 Nov 2024 20:07:08 +0000
Message-ID: <355056.rc1837140880@nixpkgs.nixlore.dev>
In-Reply-To: <355056.patch.1b31d43bdca9@nixpkgs.nixlore.dev>
References: <355056@nixpkgs.nixlore.dev> <355056.patch.1b31d43bdca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355056#discussion_r1837140880
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twig-language-server/package.nix b/pkgs/by-name/tw/twig-language-server/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mkdir -p $out/packages
> +    chmod +x $out/bin
> +    chmod +x $out/node_modules
> +
> +    cp -R ./node_modules/twig-language-server $out/bin
> +    cp -R ./packages $out/
> +    cp -R ./node_modules/* $out/node_modules
> +    runHook postInstall

This doesn't seem to work, it seems to just copy the directory for the package into `bin`. Also, `node_modules` and `packages` should be in `$out/lib` based on existing hierarchy conventions.

What you need to do is copy `node_modules` and `packages` into `lib` then make a wrapper script that runs the entrypoint.

Consider something like this instead:

```nix
  installPhase = ''
    runHook preInstall
    mkdir -p $out/{bin,lib}
    cp -R node_modules packages $out/lib
    makeWrapper ${lib.getExe nodejs} $out/bin/twig-language-server \
      --inherit-argv0 \
      --prefix NODE_PATH : $out/lib/node_modules \
      --add-flags $out/lib/packages/language-server/out/index.js
    runHook postInstall
  '';
```

(In case it isn't obvious, this also requires `nodejs` to be added to the inputs up above.)

If the upstream codebase handles npm install properly in the future, and installs its own script, we can get rid of the entire `installPhase` script and let the NPM hooks take care of it, but it seems this is necessary for now. Possibly worth bugging the upstream more (but not important for getting this merged in my opinion.)
