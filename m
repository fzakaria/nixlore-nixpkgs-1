From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Wed, 13 Aug 2025 17:10:41 +0000
Message-ID: <371092.rc2274125789@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2269813664@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2269813664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2274125789
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -241,7 +243,8 @@ let
>              (
>                isAndroid
>                || isGnu
> -              || isMusl # Linux (allows multiple libcs)
> +              || isMusl
> +              || isMlibc # Linux (allows multiple libcs)

I've decided to do (isMlibc && isLinux) because other ports of mlibc may or may not have shared libraries.
