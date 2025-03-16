From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamcontroller: 1.5.0-beta.7 -> 1.5.0-beta.8
Date: Sun, 16 Mar 2025 04:33:55 +0000
Message-ID: <389259.rc1997479769@nixpkgs.nixlore.dev>
In-Reply-To: <389259.rc1995750304@nixpkgs.nixlore.dev>
References: <389259@nixpkgs.nixlore.dev> <389259.rc1995750304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389259#discussion_r1997479769
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/streamcontroller.nix b/nixos/modules/programs/streamcontroller.nix
> @@ -14,7 +14,10 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> -    environment.systemPackages = [ cfg.package ];
> +    environment.systemPackages =
> +      [ cfg.package ]

I think `python` and `kdotool` should not be in `environment.systemPackages` as global `PATH` would be polluted. Would it work if we just add them to `PATH` in the `makeWrapper` in `pkgs/by-name/st/streamcontroller/package.nix`?

Then add `isKde` as an option of `pkgs/by-name/st/streamcontroller/package.nix`, and add `pkgs.streamcontroller.override { isKde =  config.services.desktopManager.plasma6.enable; }` to `environment.systemPackages` here
