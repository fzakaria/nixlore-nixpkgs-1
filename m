From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Sat, 27 Apr 2024 06:22:49 +0000
Message-ID: <293498.rc1581742225@nixpkgs.nixlore.dev>
In-Reply-To: <293498.rc1531436723@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.rc1531436723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1581742225
X-GitHub-Login: afh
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

Once again an excellent analysis from you, @ShamrockLee 😃👍

`pkgs/by-name/py/pyxel/package.nix` seems to also use `dontCheck` and is built using `buildPythonApplication` (defined in [`pkgs/development/interpreters/python/python-packages-base.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/python-packages-base.nix), which also does not seem to offer `dontCheck`).
Anything we can do to confirm that the `dontCheck` used in the python packages is indeed a mistake prior to creating a PR? Or should I (unless you prefer to do it yourself) create a PR to get more eyes on this?
