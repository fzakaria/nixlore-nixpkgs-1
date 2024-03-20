From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Wed, 20 Mar 2024 01:56:12 +0000
Message-ID: <293498.rc1531438958@nixpkgs.nixlore.dev>
In-Reply-To: <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1531438958
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/install-binary-package/default.nix b/pkgs/os-specific/darwin/install-binary-package/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dontConfigure = args.dontConfigure or true;
> +  dontBuild = args.dontBuild or true;
> +  dontStrip = args.dontStrip or true;
> +  dontFixup = args.dontFixup or true;
> +  dontCheck = args.dontCheck or true;
> +  doInstallCheck = args.doInstallCheck or false;
> +
> +  sourceRoot = "${args.pname}/${sourceRoot}";

```suggestion
  sourceRoot = args.sourceRoot or args.pname;
```

Just give it a sensible default.

(Replace `args.pname` with `finalAttrs.pname` if you would like to adopt the fixed-point-arguments style.)
