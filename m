From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape: 1.3.2 -> 1.4
Date: Tue, 10 Dec 2024 22:36:58 +0000
Message-ID: <348253.rc1879010426@nixpkgs.nixlore.dev>
In-Reply-To: <348253.rc1879001640@nixpkgs.nixlore.dev>
References: <348253@nixpkgs.nixlore.dev> <348253.rc1879001640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253#discussion_r1879010426
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -182,14 +168,34 @@ stdenv.mkDerivation rec {
> [...]
> +        fd
> +        yq
> +      ];
> +      inherit (finalAttrs) src;
> +    } ''
> +      unpackPhase
> +        tomlq --slurp 'map(.tool.poetry.dependencies | to_entries | map(.key)) | flatten | map(ascii_downcase) | unique' $(fd pyproject.toml) > "$out"
> +      '';

No problem. I admit, I also didn't look too closely at the indentation.
