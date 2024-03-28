From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flye: init at 2.9.3
Date: Thu, 28 Mar 2024 20:56:43 +0000
Message-ID: <299431.rc1543638986@nixpkgs.nixlore.dev>
In-Reply-To: <299431.rc1540694432@nixpkgs.nixlore.dev>
References: <299431@nixpkgs.nixlore.dev> <299431.rc1540694432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299431#discussion_r1543638986
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flye/package.nix b/pkgs/by-name/fl/flye/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    zlib
> +    curl
> +    libdeflate
> +  ];
> +
> +  preConfigure = ''
> +    substituteInPlace flye/polishing/alignment.py \
> +      --replace "/bin/bash" "${bash}/bin/bash"

1. `patchShebang` does not seem to exist.  i assume you mean `patchShebangs`?
2. `patchShebangs` certainly does not do the same thing as `substitueInPlace`.  both modify files in place, but the nature of those modifications are completely different.

`patchShebangs` only patches lines that start with `#!`, whereas `substituteInPlace` only performs the replacements you tell it to.

also, `patchShebangs` is run by default as part of fixupPhase.
