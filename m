From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Sat, 27 Apr 2024 13:16:18 +0000
Message-ID: <293498.rc1581829370@nixpkgs.nixlore.dev>
In-Reply-To: <293498.rc1531436723@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.rc1531436723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1581829370
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/install-binary-package/default.nix b/pkgs/os-specific/darwin/install-binary-package/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenvNoCC.mkDerivation (args // {
> +  dontMakeSourcesWritable = args.dontMakeSourcesWritable or true;
> +  dontPatch = args.dontPatch or true;
> +  dontConfigure = args.dontConfigure or true;
> +  dontBuild = args.dontBuild or true;
> +  dontStrip = args.dontStrip or true;
> +  dontFixup = args.dontFixup or true;
> +  dontCheck = args.dontCheck or true;

> Anything we can do to confirm that the dontCheck used in the python packages is indeed a mistake prior to creating a PR?

The proof turns out to be quite simple:

```
nix-repl> pkgs = import ./. { }             
nix-repl> pkgs.pyxel
«derivation /nix/store/rr3d1w5j622sy9xw032wzp69dr8fz15j-pyxel-2.0.7.drv»

nix-repl> pkgs.pyxel.doInstallCheck
true

nix-repl> (pkgs.pyxel.overridePythonAttrs (_: { doCheck = false; }))
«derivation /nix/store/mycyaxdzwqgi6x0aylzmljh7zb0xr22w-pyxel-2.0.7.drv»

nix-repl> (pkgs.pyxel.overridePythonAttrs (_: { doCheck = false; })).doInstallCheck
false
```

> Or should I (unless you prefer to do it yourself) create a PR to get more eyes on this?

It would be helpful for people who use and maintain these packages.

That said, I wonder whether those packages really need their install checks disabled if they build fine without. Feel free to tag the package maintainers in the PR description.
