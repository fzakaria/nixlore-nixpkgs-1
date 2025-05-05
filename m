From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oakctl: init at 0.2.12
Date: Mon, 05 May 2025 06:57:29 +0000
Message-ID: <403889.rc2072927408@nixpkgs.nixlore.dev>
In-Reply-To: <403889.rc2072722981@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev> <403889.rc2072722981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889#discussion_r2072927408
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oakctl/package.nix b/pkgs/by-name/oa/oakctl/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libgcc ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    install -D -m 0755 $src $out/bin/oakctl

and works also on `darwin`
