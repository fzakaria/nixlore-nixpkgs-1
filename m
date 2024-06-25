From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Tue, 25 Jun 2024 05:34:59 +0000
Message-ID: <302269.rc1652011446@nixpkgs.nixlore.dev>
In-Reply-To: <302269.rc1651912989@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.rc1651912989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1652011446
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  makeFlags = [
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -d $out/bin
> +    install -m755 srm sdmem sswap sfill $out/bin/

I previously tried this method but package build fails so i use the install -d and install -m saperately,
