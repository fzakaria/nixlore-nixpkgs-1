From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Fri, 22 Mar 2024 12:32:17 +0000
Message-ID: <296361.rc1535500157@nixpkgs.nixlore.dev>
In-Reply-To: <296361.rc1527557874@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.rc1527557874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1535500157
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/workout-tracker.nix b/nixos/modules/services/misc/workout-tracker.nix
> @@ -0,0 +1,121 @@
> [...]
> +        description = lib.mdDoc "Web interface address.";
> +      };
> +
> +      port = mkOption {
> +        type = types.port;
> +        default = 8080;
> +        description = lib.mdDoc "Web interface port.";
> +      };

This is not really what I meant unfortunately. I meant that you define a `settings` option (as you did) and then autogenerate the full environment for the systemd service from it. You can find one example for this here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/paperless.nix#L30-L34
