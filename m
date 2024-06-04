From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add extraSetFlags to configure daemon
Date: Tue, 04 Jun 2024 22:08:29 +0000
Message-ID: <309551.rc1626656007@nixpkgs.nixlore.dev>
In-Reply-To: <309551.patch.81a58be20b46@nixpkgs.nixlore.dev>
References: <309551@nixpkgs.nixlore.dev> <309551.patch.81a58be20b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309551#discussion_r1626656007
X-GitHub-Login: SuperSandro2000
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

Do we need a condition here like above or not? I don't know.
