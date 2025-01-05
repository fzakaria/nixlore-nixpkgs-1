From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtommath: fix cross build
Date: Sun, 05 Jan 2025 11:11:01 +0000
Message-ID: <370328.rc1903247824@nixpkgs.nixlore.dev>
In-Reply-To: <370328.patch.8457f10d350e@nixpkgs.nixlore.dev>
References: <370328@nixpkgs.nixlore.dev> <370328.patch.8457f10d350e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370328#discussion_r1903247824
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtommath/package.nix b/pkgs/by-name/li/libtommath/package.nix
> @@ -14,21 +14,24 @@ stdenv.mkDerivation rec {
> [...]
> +      CC=${stdenv.cc.targetPrefix}cc \
>        INSTALL_GROUP=$(id -g) \
>        INSTALL_USER=$(id -u))
>    '';
>  
>    makefile = "makefile.shared";
>  
> +  env.CC = "${stdenv.cc.targetPrefix}cc";

```suggestion
```

builds for me w/o setting `env.CC`, since it's already in makeFlagsArray above.
