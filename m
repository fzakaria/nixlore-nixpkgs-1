From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Tue, 29 Oct 2024 21:39:26 +0000
Message-ID: <312995.rc1821563947@nixpkgs.nixlore.dev>
In-Reply-To: <312995.patch.602605237b42@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.patch.602605237b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1821563947
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fermi2/package.nix b/pkgs/by-name/fe/fermi2/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "lh3";
> +    repo = "fermi2";
> +    rev = "cb1410972b2bd330883823116931ae67ead8b30f";
> +    hash = "sha256-jDn1OBuGWDMEHI5A3R9meOykEGM6yjItSnUpx36DxgA=";
> +  };
> +
> +  buildInputs = [ zlib ];
> +  installPhase = ''

use default compiler for platform. this fixes platforms that use clang and not gcc
```suggestion
  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
  installPhase = ''
```
