From: "kenshineto" <kenshineto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Fri, 02 May 2025 14:50:12 +0000
Message-ID: <395534.rc2071729055@nixpkgs.nixlore.dev>
In-Reply-To: <395534.rc2071724945@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev> <395534.rc2071724945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#discussion_r2071729055
X-GitHub-Login: kenshineto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "2.5.7";
> +  src = fetchurl {
> +    url = "https://github.com/homestuck/unofficial-homestuck-collection/releases/download/${version}/The-Unofficial-Homestuck-Collection-${version}.AppImage";
> +    hash = "sha256-Nd+Uf3HY8MNx/8IZW5lLqsead6LMptjyVT1tTfl8K1A=";
> +  };
> +  contents = appimageTools.extract { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {

Upstream builds it as a outdated yarn package, which is not simple to package in nixos. It requires an older version of electron and yarn that nix does not package, and a whole other host of issues due to old package versions.

It fails to build with newer versions of electron packages. I tried adding flags to force it to build, which it failed at doing.
