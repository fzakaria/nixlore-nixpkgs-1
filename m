From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rustdesk: add headless mode support
Date: Tue, 23 Jul 2024 10:54:04 +0000
Message-ID: <328862.rc1687852451@nixpkgs.nixlore.dev>
In-Reply-To: <328862.patch.9198477a8c26@nixpkgs.nixlore.dev>
References: <328862@nixpkgs.nixlore.dev> <328862.patch.9198477a8c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328862#discussion_r1687852451
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/rustdesk.nix b/nixos/modules/services/monitoring/rustdesk.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +    environment.systemPackages = [ pkgs.rustdesk ];
> +
> +    systemd.services.rustdesk = {
> +      enable = true;
> +      description = "rustdesk";
> +      serviceConfig = {
> +        ExecStart = "${pkgs.rustdesk}/bin/rustdesk --service";

You should use mkPackageOption and lib.getExe so we can override the package used for the service.
