From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Thu, 24 Oct 2024 13:48:29 +0000
Message-ID: <333837.rc1815029885@nixpkgs.nixlore.dev>
In-Reply-To: <333837.rc1814327180@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev> <333837.rc1814327180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#discussion_r1815029885
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu-rs-full/package.nix b/pkgs/by-name/dm/dmenu-rs-full/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +# This version of the dmenu-rs package is built with all the plugins that have
> +# been checked into the upstream repository. If you'd like to further
> +# customize dmenu-rs, either disabling specific plugins or enabling additional
> +# plugins from outside of the dmenu-rs repository, you'll have to build it
> +# from the source.
> +# See: https://github.com/Shizcow/dmenu-rs#plugins
> +stdenv.mkDerivation rec {

Maybe converting both `dmenu-rs-full` and `dmenu-rs` to use `rustPlatform.buildRustPackage` (if it ends up being simpler than the current setup) is something I can add in a separate commit and PR.
