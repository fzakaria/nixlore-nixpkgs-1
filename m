From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] no-broken-symlinks: restrict checks to symlinks pointing inside the store
Date: Fri, 24 Jan 2025 01:42:24 +0000
Message-ID: <376261.rc1927970901@nixpkgs.nixlore.dev>
In-Reply-To: <376261.patch.1166b63c1d53@nixpkgs.nixlore.dev>
References: <376261@nixpkgs.nixlore.dev> <376261.patch.1166b63c1d53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376261#discussion_r1927970901
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/no-broken-symlinks.nix b/pkgs/test/stdenv/no-broken-symlinks.nix
> @@ -22,6 +22,10 @@ let
>      ln -s${if absolute then "r" else ""} "$out/valid" "$out/valid-symlink"
>    '';
>  
> +  mkValidSymlinkOutsideNixStore = absolute: ''
> +    ln -s${if absolute then "r" else ""} "/etc/my_file" "$out/valid-symlink"

The condition is inverted here, right?
