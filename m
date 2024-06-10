From: "aca" <aca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add extraSetFlags to configure daemon
Date: Mon, 10 Jun 2024 12:36:14 +0000
Message-ID: <309551.rc1633175893@nixpkgs.nixlore.dev>
In-Reply-To: <309551.rc1626656007@nixpkgs.nixlore.dev>
References: <309551@nixpkgs.nixlore.dev> <309551.rc1626656007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309551#discussion_r1633175893
X-GitHub-Login: aca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -120,6 +129,18 @@ in {
> [...]
> +    systemd.services.tailscaled-set = mkIf (cfg.extraSetFlags != []) {
> +      after = ["tailscaled.service"];
> +      wants = ["tailscaled.service"];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +      };
> +      script = ''

If it does not exist, it will just run command `tailscale set` and it's pointless.
