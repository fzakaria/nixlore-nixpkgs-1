From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 06:35:41 +0000
Message-ID: <307880.rc1667315933@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667253855@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667253855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667315933
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +    openssl
> +    xar
> +  ] ++ lib.optionals stdenv.isDarwin [ darwin.dyld ] ++ lib.optionals stdenv.isLinux [ libdispatch ];
> +
> +  mesonBuildType = "release";
> +
> +  mesonFlags = [
> +    (lib.mesonOption "b_ndebug" "if-release")

yeah, maybe a comment in case someone tries to compile with asserts enabled. tho i haven't use meson much so if it is generally obvious feel free to leave it.
