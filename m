From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Wed, 26 Jun 2024 14:23:40 +0000
Message-ID: <320060.rc1654974750@nixpkgs.nixlore.dev>
In-Reply-To: <320060.patch.f8639ea08de7@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev> <320060.patch.f8639ea08de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#discussion_r1654974750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -0,0 +1,93 @@
> [...]
> +    systemd.services.homebox = {
> +      after = ["network.target"];
> +      environment = cfg.settings;
> +      serviceConfig = {
> +        User = "homebox";
> +        Group = "homebox";
> +        ExecStart = lib.getExe cfg.package;
> +        DynamicUser = true;

Services which store lots of data, should not use DynamicUser as the chown can take a good chunk of time
