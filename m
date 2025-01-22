From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Wed, 22 Jan 2025 19:15:09 +0000
Message-ID: <370750.rc1925840765@nixpkgs.nixlore.dev>
In-Reply-To: <370750.rc1925310369@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev> <370750.rc1925310369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#discussion_r1925840765
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/no-broken-symlinks.nix b/pkgs/test/stdenv/no-broken-symlinks.nix
> @@ -0,0 +1,123 @@
> [...]
> +let
> +  inherit (lib.strings) concatStringsSep;
> +  inherit (pkgs) runCommand;
> +  inherit (pkgs.testers) testBuildFailure;
> +
> +  mkDanglingSymlink = ''
> +    ln -sr "$out/dangling" "$out/dangling-symlink"
> +  '';

Fixed in 51b2764e9fcd4ef768de7590ce796d619ef82cd2
