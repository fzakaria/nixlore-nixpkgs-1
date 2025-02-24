From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gtklock: init
Date: Mon, 24 Feb 2025 09:07:20 +0000
Message-ID: <383430.rc1967244299@nixpkgs.nixlore.dev>
In-Reply-To: <383430.rc1962082641@nixpkgs.nixlore.dev>
References: <383430@nixpkgs.nixlore.dev> <383430.rc1962082641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383430#discussion_r1967244299
X-GitHub-Login: Aleksanaa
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

> Perhaps using `builtins.readDir`, although I don't know if that would be a preferred way.

That's Input From Derivation. If it's really necessary we can put a `passthru.moduleFile` in the package, but it's not needed as of now.
