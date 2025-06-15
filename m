From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wslink: init at 2.3.4
Date: Sun, 15 Jun 2025 10:57:37 +0000
Message-ID: <416458.rc2147527761@nixpkgs.nixlore.dev>
In-Reply-To: <416458.rc2147402247@nixpkgs.nixlore.dev>
References: <416458@nixpkgs.nixlore.dev> <416458.rc2147402247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416458#discussion_r2147527761
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wslink/default.nix b/pkgs/development/python-modules/wslink/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # add missing version string to dist-info
> +  postPatch = ''
> +    sed -i "/name *= */a\    version='${version}'," python/setup.py
> +  '';
> +
> +  preConfigure = ''
> +    cd python
> +  '';

Another concern about setting souce root via "${src.name}/python" is about the unpacked tarball source.

For example : 
```
  src = fetchurl {
    url = "https://github.com/Kitware/wslink/archive/refs/tags/v2.3.4.tar.gz";
    hash = "sha256-SybJvGZaVxvd57BWW3D4VQ/bHUB8Da0yEaPWS35CO+E=";
  };
  
  sourceRoot = "${src.name}/python";

  # add missing version string to dist-info
  postPatch = ''
    sed -i "/name *= */a\    version='${version}'," setup.py
  '';  
```
will set sourceRoot  = "v2.3.4.tar.gz/python" and result in build failure.
