From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gtklock: init
Date: Wed, 19 Feb 2025 17:18:59 +0000
Message-ID: <383430.rc1962082641@nixpkgs.nixlore.dev>
In-Reply-To: <383430.patch.65a759f7b464@nixpkgs.nixlore.dev>
References: <383430@nixpkgs.nixlore.dev> <383430.patch.65a759f7b464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383430#discussion_r1962082641
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/gtklock.nix b/nixos/modules/programs/wayland/gtklock.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    programs.gtklock.config = {
> +      style = lib.mkIf (cfg.style != null) (pkgs.writeText "style.css" cfg.style);
> +
> +      modules = lib.mkIf (cfg.modules != [ ]) (
> +        lib.concatMapStringsSep ";" (
> +          pkg: "${pkg}/lib/gtklock/${lib.removePrefix "gtklock-" pkg.pname}.so"

Maybe there's a better way to do this than deriving the .so filename from pname? Perhaps using `builtins.readDir`, although I don't know if that would be a preferred way.
