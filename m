From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kshutdown: init at 5.91-beta
Date: Tue, 26 Mar 2024 10:45:35 +0000
Message-ID: <298729.rc1538991626@nixpkgs.nixlore.dev>
In-Reply-To: <298729.patch.fe78a1b27bb5@nixpkgs.nixlore.dev>
References: <298729@nixpkgs.nixlore.dev> <298729.patch.fe78a1b27bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298729#discussion_r1538991626
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/kshutdown/package.nix b/pkgs/by-name/ks/kshutdown/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +, libsForQt5
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "kshutdown";
> +  version = "5.91-beta";
> +
> +  meta = {

1. `meta` typically goes to the end. It's purely stylistic but is in line with how others are done.
2. Another common pattern is `meta = with lib; {` so you can drop the `lib` bits further down
