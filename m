From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.networkmanager: mark unsupported
Date: Wed, 08 May 2024 09:12:05 +0000
Message-ID: <310051.rc1593703537@nixpkgs.nixlore.dev>
In-Reply-To: <310051.patch.f4c431387c39@nixpkgs.nixlore.dev>
References: <310051@nixpkgs.nixlore.dev> <310051.patch.f4c431387c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310051#discussion_r1593703537
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
> @@ -216,5 +216,7 @@ stdenv.mkDerivation rec {
>      changelog = "https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/raw/${version}/NEWS";
>      maintainers = teams.freedesktop.members ++ (with maintainers; [ domenkozar obadz ]);
>      platforms = platforms.linux;
> +    # Mandatory shared libraries.
> +    meta.badPlatforms = [ lib.systems.inspect.patterns.isStatic ];

Actually, maybe move the comment inside so it is clearer what it belongs to if more bad platforms are added?
