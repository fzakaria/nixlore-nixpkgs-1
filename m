From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Sun, 31 Mar 2024 04:30:08 +0000
Message-ID: <300402.rc1545540650@nixpkgs.nixlore.dev>
In-Reply-To: <300402.patch.e683c1658d06@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev> <300402.patch.e683c1658d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#discussion_r1545540650
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
> @@ -148,29 +155,69 @@ in
> [...]
> -      # Trick build system into believing we have .git
> +    # We don't use system libraries because dfhack needs old C++ ABI.
> +    buildInputs = [ zlib ]
> +      ++ lib.optional isV50 SDL2
> +      ++ lib.optional (!isV50) SDL
> +      ++ lib.optionals enableStoneSense [ allegro5 libGLU libGL ];
> +
> +    preConfigure = lib.optionalString isV50 ''

These shouldn't have the lib.* prefix
