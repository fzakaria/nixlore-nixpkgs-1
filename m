From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sun, 04 Aug 2024 13:13:06 +0000
Message-ID: <331491.rc1703192875@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1703192875
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +
> +      mkdir -p $out/bin
> +      ln -s $out/opt/material-maker $out/bin/material-maker
> +
> +      cp -r $src/doc $out/share
> +      cp -r $src/examples $examples
> +
> +      for output in ${builtins.concatStringsSep " " finalAttrs.meta.outputsToInstall}; do

```suggestion
      for output in $(getAllOutputNames); do
```

As I understand it, `meta.outputsToInstall` is used for the default outputs, which isn't a problem here since `doc` and `examples` are in the default already.

However, we will typically change `outputs`, so we need to match all cases from that. Also, if `meta.outputsToInstall` changes, the package will be rebuilt, and we don't want that to happen as changes to meta shouldn't cause a rebuild.

Example, try to build with:
```
nix-build -E 'with import ./. {}; (material-maker.overrideAttrs { outputs = ["out" "doc"]; })'
```

- If `outputsToInstall = finalAttrs.outputs;`: No problem since overriding `outputs` will also override `outputsToInstall` and everything works. However, this doesn't sound correct to me because `outputsToInstall` is the default and shouldn't depend on `outputs`.

- If we pin `outputsToInstall = [ "out" "doc" "examples" ];`: This doesn't work since we're looping over `outputsToInstall` which has "examples", but the overriden outputs does not, and so the destination `$examples` will not exist.
