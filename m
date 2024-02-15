From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: add `USE_SDL` and `USE_DISCORD_RPC` flags
Date: Thu, 15 Feb 2024 01:47:05 +0000
Message-ID: <288890.rc1490268487@nixpkgs.nixlore.dev>
In-Reply-To: <288890.rc1490254944@nixpkgs.nixlore.dev>
References: <288890@nixpkgs.nixlore.dev> <288890.rc1490254944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288890#discussion_r1490268487
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
> @@ -72,6 +72,8 @@ stdenv.mkDerivation {
>      "-DUSE_SYSTEM_PUGIXML=ON"
>      "-DUSE_SYSTEM_FLATBUFFERS=ON"
>      "-DUSE_SYSTEM_SDL=ON"
> +    "-DUSE_SDL=ON"
> +    "-DUSE_DISCORD_RPC=ON"

What's deprecated? `USE_SDL=ON` should probably be unconditional.

`USE_DISCORD_RPC=ON` imo should be in a `use` option and default to off. Or we should at least flip the default setting to off. Discord has no business in what I'm playing.
