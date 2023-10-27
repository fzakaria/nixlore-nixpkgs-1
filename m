From: "whiteley" <whiteley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wslay: init at 1.1.1
Date: Fri, 27 Oct 2023 22:46:37 +0000
Message-ID: <263831.rc1375103748@nixpkgs.nixlore.dev>
In-Reply-To: <263831.rc1375015370@nixpkgs.nixlore.dev>
References: <263831@nixpkgs.nixlore.dev> <263831.rc1375015370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263831#discussion_r1375103748
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wslay/package.nix b/pkgs/by-name/ws/wslay/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "release-${version}";
> +    hash = "sha256-xKQGZO5hNzMg+JYKeqOBsu73YO+ucBEOcNhG8iSNYvA=";
> +  };
> +
> +  checkInputs = [ cunit ];
> +  doCheck = true;
> +
> +  nativeBuildInputs = [ cmake ];

It failed when I tried to build the package without it. Honestly, I didn't dig in much to figure out why but this solved the issue.

```
this derivation will be built:
  /nix/store/2r0ar63wa28wdjmgr6wsmsii4rkg2rlm-wslay-1.1.1.drv
building '/nix/store/2r0ar63wa28wdjmgr6wsmsii4rkg2rlm-wslay-1.1.1.drv'...
unpacking sources
unpacking source archive /nix/store/pd4mc63p63fh4pz2w25kh953rkn2v9nf-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
no Makefile or custom buildPhase, doing nothing
running tests
no Makefile or custom checkPhase, doing nothing
installing
no Makefile or custom installPhase, doing nothing
post-installation fixup
error: builder for '/nix/store/2r0ar63wa28wdjmgr6wsmsii4rkg2rlm-wslay-1.1.1.drv' failed to produce output path for output 'out' at '/nix/store/2r0ar63wa28wdjmgr6wsmsii4rkg2rlm-wslay-1.1.1.drv.chroot/nix/store/sfppd24qm5glin7jgl6d51pwmwp9p7nr-wslay-1.1.1'
```
