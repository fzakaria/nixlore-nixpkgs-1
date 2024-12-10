From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeref: init at 0.3.3
Date: Tue, 10 Dec 2024 21:02:51 +0000
Message-ID: <324581.rc1878852117@nixpkgs.nixlore.dev>
In-Reply-To: <324581.rc1865013587@nixpkgs.nixlore.dev>
References: <324581@nixpkgs.nixlore.dev> <324581.rc1865013587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324581#discussion_r1878852117
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeref/package.nix b/pkgs/by-name/be/beeref/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  prePatch = ''
> +    # Relax install dependency requirements
> +    substituteInPlace setup.py \
> +      --replace "pyQt6>=6.5.0,<=6.6.1" "pyQt6" \
> +      --replace "pyQt6-Qt6>=6.5.0,<=6.6.1" ""
> +  '';
> +
> +  nativeBuildInputs = [ setuptools ];

not needed, setuptools is already given by buildPythonApplication
