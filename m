From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Wed, 06 Nov 2024 23:20:12 +0000
Message-ID: <354029.rc1831844636@nixpkgs.nixlore.dev>
In-Reply-To: <354029.rc1831814663@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev> <354029.rc1831814663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#discussion_r1831844636
X-GitHub-Login: thiagokokada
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

This is actually (mostly) useless since I moved to `pkgs/by-name` anyway, thanks for the reminder. The main reason I used is because I started the code inside `nixos-rebuild` directory, but now it is in a separate package the only advantage of using `fileset` here would be to filter `package.nix` that is not that important.
