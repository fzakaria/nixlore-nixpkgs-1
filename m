From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edcas-client: init at 0.2.6
Date: Mon, 15 Jan 2024 17:16:17 +0000
Message-ID: <280601.rc1452615764@nixpkgs.nixlore.dev>
In-Reply-To: <280601.rc1451055593@nixpkgs.nixlore.dev>
References: <280601@nixpkgs.nixlore.dev> <280601.rc1451055593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280601#discussion_r1452615764
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edcas-client/package.nix b/pkgs/by-name/ed/edcas-client/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    pkg-config
> +    cmake
> +    rustPlatform.bindgenHook
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace ./src/app/materials.rs --replace '/usr/share/edcas-client/' "$out/usr/share/"
> +    substituteInPlace ./src/app/settings.rs --replace '/etc/edcas-client/' "$out/etc/"

The upstream package does the path handling manually so they have to be patched for the program to not crash.
