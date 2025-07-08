From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kryoflux: init at 3.50
Date: Tue, 08 Jul 2025 21:11:33 +0000
Message-ID: <423548.rc2193450591@nixpkgs.nixlore.dev>
In-Reply-To: <423548.patch.4a437e33721b@nixpkgs.nixlore.dev>
References: <423548@nixpkgs.nixlore.dev> <423548.patch.4a437e33721b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423548#discussion_r2193450591
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryoflux/package.nix b/pkgs/by-name/kr/kryoflux/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +let
> +  archdir =
> +    if stdenv.hostPlatform.isx86_64 then
> +      "x86_64"
> +    else if stdenv.hostPlatform.isAarch64 then
> +      "arm64"
> +    else
> +      throw "unsupported platform";

You can probably do this with `platforms = with lib.platforms; lib.intersectLists linux (x86_64 ++ aarch64)` in `meta` instead.
