From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] slepc: init at 3.22.2
Date: Sun, 16 Mar 2025 08:05:58 +0000
Message-ID: <389678.rc1997516663@nixpkgs.nixlore.dev>
In-Reply-To: <389678.rc1997507147@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev> <389678.rc1997507147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678#discussion_r1997516663
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slepc/package.nix b/pkgs/by-name/sl/slepc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    substituteInPlace config/packages/sowing.py \
> +      --replace-fail "bfort = os.path.join(archdir,'bin','bfort')" \
> +      "bfort = '${sowing}/bin/bfort'"
> +  '';
> +
> +  preConfigure = ''
> +    export SLEPC_DIR=$PWD
> +  '';

$SLEPC_DIR are commonly used in makefile and should be set to the source root to slepc.
It is useful if you build slepc from another working directory. e.g. configure petsc with --download-slepc=1 will download and build slepc.
When packaging slepc alone, just set it to $PWD.
