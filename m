From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcbeautify: init at 1.4.0
Date: Sat, 10 Feb 2024 03:57:04 +0000
Message-ID: <286284.rc1484945007@nixpkgs.nixlore.dev>
In-Reply-To: <286284.rc1479748022@nixpkgs.nixlore.dev>
References: <286284@nixpkgs.nixlore.dev> <286284.rc1479748022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286284#discussion_r1484945007
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbeautify/package.nix b/pkgs/by-name/xc/xcbeautify/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +        };
> +    };
> +
> +  buildInputs = [ unzip ];
> +
> +  unpackPhase = ''
> +    unzip $src
> +  '';

Ah, a zipfile with no top level directory.

You can just ignore this suggestion or alternatively use 
```nix
  nativeBuildInputs = [ unzip ];
  sourceRoot = ".";
```
