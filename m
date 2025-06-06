From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 06 Jun 2025 23:44:19 +0000
Message-ID: <414553.rc2133078277@nixpkgs.nixlore.dev>
In-Reply-To: <414553.rc2133073837@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev> <414553.rc2133073837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#discussion_r2133078277
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcap/package.nix b/pkgs/by-name/ne/netcap/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    [
> +      libpcap
> +    ]
> +    ++ lib.optionals withDpi [
> +      ndpi
> +    ];
> +
> +  propagatedBuildInputs = lib.optionals withDpi [

iiuc that's what `buildInputs` is for (in contrast to `nativeBuildInputs` which are only available at build time). for dependency propagation see https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies-propagated
