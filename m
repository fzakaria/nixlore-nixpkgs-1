From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Wed, 06 Nov 2024 22:54:56 +0000
Message-ID: <354029.rc1831814663@nixpkgs.nixlore.dev>
In-Reply-To: <354029.patch.9e6ece3ee14c@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev> <354029.patch.9e6ece3ee14c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#discussion_r1831814663
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fs.toSource {
> +    root = ./.;
> +    fileset = fs.unions [
> +      ./nixos_rebuild
> +      ./pyproject.toml
> +      ./tests
> +    ];
> +  };

@emilazy ahead-of-time warning about a potential new installer test issue ;)

@thiagokokada see https://github.com/NixOS/nixpkgs/pull/352491 for context. It may be best to avoid using fileset for now.
