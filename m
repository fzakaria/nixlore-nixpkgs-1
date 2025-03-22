From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: init at 25.2
Date: Sat, 22 Mar 2025 14:18:38 +0000
Message-ID: <391729.rc2008782364@nixpkgs.nixlore.dev>
In-Reply-To: <391729.rc2008763937@nixpkgs.nixlore.dev>
References: <391729@nixpkgs.nixlore.dev> <391729.rc2008763937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391729#discussion_r2008782364
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miktex/package.nix b/pkgs/by-name/mi/miktex/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +          stdenv.hostPlatform.darwinArch
> +        else
> +          stdenv.hostPlatform.parsed.cpu.name;
> +      system_name = stdenv.hostPlatform.parsed.kernel.name;
> +    in
> +    ''
> +      export HOME=$(mktemp -d)
> +      export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$(pwd)/sandbox/miktex/bin/${system_name}-${system_cpu}

the additional LD_LIBRARY_PATH include necessary dynamic library for miktex to run those binary under $(pwd)/sandbox/miktex/bin during cmake buildPhase
