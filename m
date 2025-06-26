From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] SDL2_sound: 2.0.1 -> 2.0.4; modernize
Date: Thu, 26 Jun 2025 16:48:32 +0000
Message-ID: <420257.rc2169482734@nixpkgs.nixlore.dev>
In-Reply-To: <420257.rc2169226632@nixpkgs.nixlore.dev>
References: <420257@nixpkgs.nixlore.dev> <420257.rc2169226632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420257#discussion_r2169482734
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2_sound/package.nix b/pkgs/by-name/sd/SDL2_sound/package.nix
> @@ -2,53 +2,52 @@
> [...]
> +      zlib
> +
> +      # various vendored decoders
> +      publicDomain
> +
> +      # timidity
> +      artistic1
> +      lgpl21Only

It turns out timidity is not packaged as a library in nixpkgs, just as a binary. Even if we fixed that the SDL2_sound still uses a custom fork based on `v0.2i` while the nixpkgs uses sources of timidity++ fork at `2.15.0`.
