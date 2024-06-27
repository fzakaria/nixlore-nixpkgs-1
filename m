From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Thu, 27 Jun 2024 20:07:42 +0000
Message-ID: <314440.rc1657754627@nixpkgs.nixlore.dev>
In-Reply-To: <314440.rc1656960361@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.rc1656960361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1657754627
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -0,0 +1,344 @@
> [...]
> +          "${cfg.configFile}:${env.RAD_HOME}/config.json"
> +          "${if isPath cfg.publicKeyFile then cfg.publicKeyFile else pkgs.writeText "radicle.pub" cfg.publicKeyFile}:${env.RAD_HOME}/keys/radicle.pub"
> +        ];
> +        KillMode = "process";
> +        StateDirectory = [ "radicle" ];
> +        DynamicUser = true;
> +        # The "radicale" user will be allocated when the first of the "radicle-*" services starts,
> +        # it will be shared among them, and be released when the last one of them exits.

@SuperSandro2000, what strange behavior do you have in mind? because it's [a setup suggested by Lennart Poettering](https://github.com/systemd/systemd/issues/7253#issuecomment-344289925):

> note that you can actually run multiple independent services as the same dynamic user. Wouldn't that already get you quite far? i.e. let's say you have five services that shall be able to mess around with each other files. Simply set DynamicUser=1 for all of them, but combine this with User= set to some common, clear user name. If you do, then the user will be allocated when the first of these services starts, and be released when the last one of them exits.
