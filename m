From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gollum: make preStart conditional
Date: Sun, 19 Jan 2025 12:45:17 +0000
Message-ID: <374981.rc1921545917@nixpkgs.nixlore.dev>
In-Reply-To: <374981.rc1921531844@nixpkgs.nixlore.dev>
References: <374981@nixpkgs.nixlore.dev> <374981.rc1921531844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374981#discussion_r1921545917
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
> @@ -165,7 +166,12 @@ in
>              ${cfg.stateDir}
>          '';
>        };
> -    };
> +    } // (lib.optionalAttrs cfg.init {

I.e. 

~~~
    systemd.services.gollum = {
      description = "Gollum wiki";
      after = [ "network.target" ];
      wantedBy = [ "multi-user.target" ];
      path = [ pkgs.git ];
      preStart = lib.mkIf cfg.init
      ''
        # This is safe to be run on an existing repo except if it is bare
        git init ${cfg.stateDir}
      '';

~~~

instead?
