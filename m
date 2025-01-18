From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1d: init at 1.0.0
Date: Sat, 18 Jan 2025 01:57:38 +0000
Message-ID: <374549.rc1920927557@nixpkgs.nixlore.dev>
In-Reply-To: <374549.patch.93a9e4d7a17f@nixpkgs.nixlore.dev>
References: <374549@nixpkgs.nixlore.dev> <374549.patch.93a9e4d7a17f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374549#discussion_r1920927557
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rav1d/package.nix b/pkgs/by-name/ra/rav1d/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  doCheck = false;
> +
> +  preConfigure = ''
> +    mkdir -p build
> +  '';
> +
> +  configurePhase = ''
> +    meson build --prefix=$out

add `runHook postConfigure` maybe?
