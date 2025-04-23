From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rspamd: fix openblas not actually being enabled, enable fasttext
Date: Wed, 23 Apr 2025 00:57:30 +0000
Message-ID: <400709.rc2055093784@nixpkgs.nixlore.dev>
In-Reply-To: <400709.rc2054783212@nixpkgs.nixlore.dev>
References: <400709@nixpkgs.nixlore.dev> <400709.rc2054783212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400709#discussion_r2055093784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
> @@ -80,6 +82,8 @@ stdenv.mkDerivation rec {
>      "-DDBDIR=/var/lib/rspamd"
>      "-DLOGDIR=/var/log/rspamd"
>      "-DLOCAL_CONFDIR=/etc/rspamd"
> +    "-DENABLE_BLAS=${if withBlas then "ON" else "OFF"}"

That wouldn't work as they explicitly check for the string "ON". Probably a bug in their cmake but I didn't bother to fix it.
