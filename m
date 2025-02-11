From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Proftpd: init
Date: Tue, 11 Feb 2025 14:47:42 +0000
Message-ID: <379111.rc1950992180@nixpkgs.nixlore.dev>
In-Reply-To: <379111@nixpkgs.nixlore.dev>
References: <379111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379111#discussion_r1950992180
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/proftpd.nix b/nixos/modules/services/networking/proftpd.nix
> @@ -0,0 +1,34 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.proftpd = {
> +      description = "Proftpd ftp server";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/proftpd -c ${configFile}";
> +        User = "root";
> +        Group = "root";

Does it actually need to run as root by default?
We could still add `CAP_NET_BIND_SERVICE` via systemd to the process for people who actually want port 21.
