From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] no-broken-symlinks: restrict checks to symlinks pointing inside the store
Date: Fri, 24 Jan 2025 02:56:25 +0000
Message-ID: <376261.rc1928018001@nixpkgs.nixlore.dev>
In-Reply-To: <376261.rc1927970901@nixpkgs.nixlore.dev>
References: <376261@nixpkgs.nixlore.dev> <376261.rc1927970901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376261#discussion_r1928018001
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

Right, so it’s absolute by default and `-r` would make it relative? So `if absolute then "" else "r"` would be correct? Am I misunderstanding?
