From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Mon, 30 Oct 2023 12:02:12 +0000
Message-ID: <264331.rc1376088274@nixpkgs.nixlore.dev>
In-Reply-To: <264331.rc1376044391@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev> <264331.rc1376044391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#discussion_r1376088274
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -0,0 +1,325 @@
> [...]
> +    package = mkPackageOption pkgs "guix" {
> +      extraDescription = ''
> +        It should contain {command}`guix-daemon` and {command}`guix` executable.
> +      '';
> +    };
> +
> +    storeDir = mkOption {
> +      type = types.str;

Yeah, seems so.

I was made aware recently, that some paths used in systemd services can start with variables like `%d`, which gets invalidated by `types.path`. But `stateDir` doesn't seem to be used in this way here, so `types.path` is probably fine.
