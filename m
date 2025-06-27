From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 27 Jun 2025 14:23:25 +0000
Message-ID: <416148.rc2172160550@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2172160550
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +          USERS_SERVERADMIN_EMAIL=mysecretemail
> +          USERS_SERVERADMIN_PASSWORD=mysecretpassword
> +        '';
> +        example = "/etc/nixos/secrets/pangolin.env";
> +      };
> +      gerbilEnvironmentFile = lib.mkOption {
> +        type = lib.types.path;
> +        default = "/dev/null";

It'd be cleaner to set these to `null` and alter the assertion.
