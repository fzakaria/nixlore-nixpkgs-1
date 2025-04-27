From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: switch from hyperscan to vectorscan
Date: Sun, 27 Apr 2025 18:01:46 +0000
Message-ID: <402330.rc2062689721@nixpkgs.nixlore.dev>
In-Reply-To: <402330.patch.0beba4e076b4@nixpkgs.nixlore.dev>
References: <402330@nixpkgs.nixlore.dev> <402330.patch.0beba4e076b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402330#discussion_r2062689721
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suricata/package.nix b/pkgs/by-name/su/suricata/package.nix
> @@ -121,13 +120,11 @@ stdenv.mkDerivation rec {
>        "--enable-unix-socket"
>        "--localstatedir=/var"
>        "--sysconfdir=/etc"
> +      "--with-libhs-includes=${vectorscan}/include/hs"

Use lib.getDev here in case vectorscan gets multiple outputs? (I've been bitten by this more than once.)
