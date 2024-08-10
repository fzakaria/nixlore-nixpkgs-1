From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 0.1.7 -> 0.1.8
Date: Sat, 10 Aug 2024 17:23:22 +0000
Message-ID: <333708.rc1712678223@nixpkgs.nixlore.dev>
In-Reply-To: <333708.patch.0f820a65e286@nixpkgs.nixlore.dev>
References: <333708@nixpkgs.nixlore.dev> <333708.patch.0f820a65e286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333708#discussion_r1712678223
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -20,19 +20,20 @@
> [...]
> -    hash = "sha256-EdlOGL9RdO77HnZxv2UpPwrJdFH8qPrPSRtkBBV167s=";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-13xynDWoOqogUKZTf6lz267hEQGdCE+BE6acs2G3j8k=";
>    };
>  
>    cargoLock = {
> -    lockFile = ./Cargo.lock;
> +    lockFile = "${src}/Cargo.lock";

@IogaMaster thoughts? Isn't the reason we put `Cargo.lock` in nixpkgs to prevent IFD or something? (is that at all right?). see prior discussion:
- https://github.com/NixOS/nixpkgs/pull/289578#issuecomment-1951416865
- https://github.com/NixOS/nixpkgs/pull/289578#issuecomment-1951418464
