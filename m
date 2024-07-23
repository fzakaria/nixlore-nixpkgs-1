From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rustdesk: add headless mode support
Date: Tue, 23 Jul 2024 10:51:49 +0000
Message-ID: <328862.rc1687849700@nixpkgs.nixlore.dev>
In-Reply-To: <328862.patch.9198477a8c26@nixpkgs.nixlore.dev>
References: <328862@nixpkgs.nixlore.dev> <328862.patch.9198477a8c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328862#discussion_r1687849700
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/rustdesk.nix b/nixos/modules/services/monitoring/rustdesk.nix
> @@ -0,0 +1,41 @@
> [...]
> +    environment.systemPackages = [ pkgs.rustdesk ];
> +
> +    systemd.services.rustdesk = {
> +      enable = true;
> +      description = "rustdesk";
> +      serviceConfig = {
> +        ExecStart = "${pkgs.rustdesk}/bin/rustdesk --service";
> +        ExecStop = "pkill -f \"rustdesk --\"";

Why not use the pid file for this? This could potentially terminate other rustdesk instances. I'm not very familiar with systemd services but I'm sure there is a better option.
