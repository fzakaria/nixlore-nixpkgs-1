From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edcas-client: init at 0.2.6
Date: Sat, 13 Jan 2024 00:40:54 +0000
Message-ID: <280601.rc1451055593@nixpkgs.nixlore.dev>
In-Reply-To: <280601.patch.1eb69c32348f@nixpkgs.nixlore.dev>
References: <280601@nixpkgs.nixlore.dev> <280601.patch.1eb69c32348f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280601#discussion_r1451055593
X-GitHub-Login: GetPsyched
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

This is likely not required. Doubtful though, should wait for another reviewer.
