From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK32, python3Packages.wxpython: update to libsoup_3
Date: Mon, 14 Apr 2025 10:41:22 +0000
Message-ID: <398405.rc2041884776@nixpkgs.nixlore.dev>
In-Reply-To: <398405.rc2041879355@nixpkgs.nixlore.dev>
References: <398405@nixpkgs.nixlore.dev> <398405.rc2041879355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398405#discussion_r2041884776
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -43,19 +43,28 @@
> [...]
> +        src = fetchFromGitHub {
> +          owner = "prusa3d";
> +          repo = "wxWidgets";
> +          rev = "78aa2dc0ea7ce99dc19adc1140f74c3e2e3f3a26";
> +          hash = "sha256-rYvmNmvv48JSKVT4ph9AS+JdstnLSRmcpWz1IdgBzQo=";
> +          fetchSubmodules = true;
> +        };
> +      });

I had a look at both fedora and arch packaging. The trick there seems to be building the `SLIC3R` module as static. We build it as dynamic ever since prusa-slicer got darwin support, and i don't have a darwin machine to test.

Fedora also has some patches to prusa-slicer included in version 2.9.1, but we don't have that version in nixpkgs yet, see https://github.com/NixOS/nixpkgs/pull/390476. That said, even using the commits from there and building on top of it, weird cmake things just break. I have tried for a few hours and couldn't do it.

Relevant attempt to patch in `webkitgtk_4_1` support:
```nix
  wxGTK-prusa = wxGTK32.overrideAttrs (old: {
    pname = "wxwidgets-prusa3d-patched";
    version = "3.2.0";
    configureFlags = old.configureFlags ++ [ "--disable-glcanvasegl" ];
    patches = [
      (fetchpatch2 {
        # patch to support webkitgtk_4_1
        url = "https://github.com/wxWidgets/wxWidgets/pull/23633/commits/1b8664426603376b68f8ca3c54de97ec630e5940.patch?full_index=1";
        hash = "sha256-yBCOQrAhClNlDxGcuc2YjayjTuzjg2ngrtBbfQk8vSo=";
        excludes = [ "configure" ]; # does not apply, will be overridden by autoreconfHook
      })
      ./wxWidgets-Makefile.in-fix.patch
    ];
    src = fetchFromGitHub {
      owner = "prusa3d";
      repo = "wxWidgets";
      rev = "78aa2dc0ea7ce99dc19adc1140f74c3e2e3f3a26";
      hash = "sha256-rYvmNmvv48JSKVT4ph9AS+JdstnLSRmcpWz1IdgBzQo=";
      fetchSubmodules = true;
    };
    nativeBuildInputs = old.nativeBuildInputs or [] ++ [ autoconf automake gettext ];
    preConfigure = old.preConfigure or "" + ''
      aclocal -I build/aclocal
      autoconf
    '';
  });
  ```
