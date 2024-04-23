From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/devpi-server: init
Date: Tue, 23 Apr 2024 05:26:51 +0000
Message-ID: <305286.rc1575658677@nixpkgs.nixlore.dev>
In-Reply-To: <305286.rc1572678527@nixpkgs.nixlore.dev>
References: <305286@nixpkgs.nixlore.dev> <305286.rc1572678527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305286#discussion_r1575658677
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/devpi-server.nix b/nixos/modules/services/misc/devpi-server.nix
> @@ -0,0 +1,125 @@
> [...]
> +      default = false;
> +      description = "Opens the port used by the firewall.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.services.devpi-server = {

Good idea, I'll take most of these, except `ReadWritePaths` since I think that might cause issues.
