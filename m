From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fastcompmgr
Date: Sat, 24 Aug 2024 00:12:49 +0000
Message-ID: <336772.c2307945933@nixpkgs.nixlore.dev>
In-Reply-To: <336772@nixpkgs.nixlore.dev>
References: <336772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336772#issuecomment-2307945933
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @camerondugan, you will need to add a `meta` attribute set at the end of your package with the `description`, `homepage`, `license` and `maintainers` key. For this, you might need to [add yourself in maintainer list](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix).

Your pull request should have 2 commits:
```
maintainers: add https://github.com/camerondugan
fastcompmgr: init at 0.3
```

You should add the package code in `pkgs/by-name/fa/fastcompmgr/package.nix`.
It should build via `nix-build -A fastcompmgr` command.

Make sure it is also formatted with `nixfmt-rfc-style`.

You might also want to change a few things, so here is a diff: (`LICENSE_NAME` & `YOU` has to be set)

```diff
  { 
    stdenv,
    fetchFromGitHub,
    xorg,
    pkgs,
  }:
- stdenv.mkDerivation {
+ stdenv.mkDerivation (finalAttrs: {
    pname = "fastcompmgr";
    version = "0.3";
+ 
    src = fetchFromGitHub {
      owner  = "tycho-kirchner";
      repo = "fastcompmgr";
-     rev = "v0.3";
+     rev = "refs/tags/v${finalAttrs.version}";
-     sha256 = "sha256-UKX0gjhbbXSXfyw/NGA31vTOfgd4kdnxO7lIs+mkgFs=";
+     hash = "sha256-UKX0gjhbbXSXfyw/NGA31vTOfgd4kdnxO7lIs+mkgFs=";
    };

    nativeBuildInputs = [ pkgs.pkg-config ];

    buildInputs = [ 
      xorg.libX11
      xorg.libXcomposite
      xorg.libXdamage
      xorg.libXfixes
      xorg.libXrender
    ];

    installPhase = ''
      runHook preInstall
+ 
      mkdir -p $out/bin
      cp fastcompmgr $out/bin
+ 
      runHook postInstall
    '';
+
+   meta = {
+    description = "Fast compositor for X11";
+    homepage = "https://github.com/tycho-kirchner/fastcompmgr";
+    license = lib.licenses.LICENSE_NAME
+    maintainers = with lib.maintainers; [ YOU ];
+    platforms = lib.platforms.linux;
+   };
-  }
+ })
```
- #315337
- #325892
