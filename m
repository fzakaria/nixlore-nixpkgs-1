From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 05:50:53 +0000
Message-ID: <307880.rc1667286225@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667253855@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667253855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667286225
X-GitHub-Login: reckenrode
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

ld64 uses `NDEBUG` in a few places. The upstream Xcode project defines it in the project. Specifying `b_ndebug` is how Meson sets it. Should I also add a note that enabling a debug build will cause assertion failures due to UB?
