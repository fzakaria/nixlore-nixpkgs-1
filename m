From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/eintopf: init; eintopf: init at 0.13.16
Date: Thu, 04 Jul 2024 13:07:27 +0000
Message-ID: <293210.rc1665689693@nixpkgs.nixlore.dev>
In-Reply-To: <293210.patch.28512d1ba430@nixpkgs.nixlore.dev>
References: <293210@nixpkgs.nixlore.dev> <293210.patch.28512d1ba430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293210#discussion_r1665689693
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/eintopf.nix b/nixos/modules/services/web-apps/eintopf.nix
> @@ -0,0 +1,92 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.eintopf}/bin/eintopf";
> +        WorkingDirectory = "/var/lib/eintopf";
> +        StateDirectory = "eintopf" ;
> +        Environment = mapAttrsToList (k: v: "${k}=${v}") cfg.settings;

Why not use `systemd.services.<name>.environment`?
