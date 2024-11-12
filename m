From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Tue, 12 Nov 2024 18:58:38 +0000
Message-ID: <351933.rc1838618059@nixpkgs.nixlore.dev>
In-Reply-To: <351933.rc1838529984@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.rc1838529984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1838618059
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/marytts.nix b/nixos/modules/services/audio/marytts.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +    systemd.tmpfiles.settings."10-marytts" = {
> +      "${maryBase}/lib"."L+".argument = "${pkgs.symlinkJoin {
> +        name = "marytts-lib";
> +
> +        # Put user paths before default ones so that user ones have priority
> +        paths = cfg.voices ++ [ "${pkgs.marytts}/lib" ];
> +      }}";

It only takes a string and not a path nor a derivation (again you're welcome to try this for yourself)
```nix
       error: A definition for option `nodes.machine.systemd.tmpfiles.settings."10-marytts"."/var/lib/marytts/lib"."L+".argument' is not of type `string'. Definition values:
       - In `/home/leah/coding/nixpkgs/nixos/modules/services/audio/marytts.nix': <derivation marytts-lib>
```
