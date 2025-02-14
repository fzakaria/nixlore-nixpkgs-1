From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hxtools: fix shebangs
Date: Fri, 14 Feb 2025 13:18:41 +0000
Message-ID: <382023.rc1956138490@nixpkgs.nixlore.dev>
In-Reply-To: <382023.patch.1a67a646df6a@nixpkgs.nixlore.dev>
References: <382023@nixpkgs.nixlore.dev> <382023.patch.1a67a646df6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382023#discussion_r1956138490
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hx/hxtools/package.nix b/pkgs/by-name/hx/hxtools/package.nix
> @@ -27,6 +29,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  preConfigure = ''
> +    # patchShebangs doesn't pick up smm/extract_dfqshared.pm by default, because
> +    # it is not executable in source tarball. This file is made executable during
> +    # the install process.
> +    chmod +x smm/extract_dfqshared.pm
> +    patchShebangs .
> +  '';
> +

```suggestion
```

Not needed, shebang patching happens in the `fixupPhases` after the install is already done.
In fact, even without this, I still get

```
/nix/store/f1bny2j8jh4kfsl63f66zscvjwbqdh17-hxtools-20231224/bin/extract_dfqshared.pm: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/gndky4p2sjhsh0zdlqs3dnyzyslccxha-perl-5.40.0/bin/perl"
```

in the logs.
