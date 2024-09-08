From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Sun, 08 Sep 2024 13:28:57 +0000
Message-ID: <276662.rc1749233802@nixpkgs.nixlore.dev>
In-Reply-To: <276662.rc1749202471@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.rc1749202471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1749233802
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbytesize/package.nix b/pkgs/by-name/li/libbytesize/package.nix
> @@ -52,6 +55,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    strictDeps = true;
>  
> +  postInstall = ''
> +    substituteInPlace $out/${python3.sitePackages}/bytesize/bytesize.py \
> +      --replace 'CDLL("libbytesize.so.1")' "CDLL('$out/lib/libbytesize.so.1')"
> +  '';
> +
> +  pythonImportsCheck = [ "bytesize" ];

Figured it out, it looks like we if we want to use `pythonImportsCheck` then we need to also pass in `python3Packages` from `python-packages.nix`.
