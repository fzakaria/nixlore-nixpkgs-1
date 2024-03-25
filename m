From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Mon, 25 Mar 2024 20:04:06 +0000
Message-ID: <296361.rc1538168142@nixpkgs.nixlore.dev>
In-Reply-To: <296361.patch.466b994af99a@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.patch.466b994af99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1538168142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/workout-tracker.nix b/nixos/modules/services/misc/workout-tracker.nix
> @@ -0,0 +1,123 @@
> [...]
> +    systemd.services.workout-tracker = {
> +      description = "A workout tracking web application for personal use (or family, friends), geared towards running and other GPX-based activities";
> +      wantedBy = [ "multi-user.target" ];
> +      environment = {
> +        WT_BIND = "${cfg.settings.address}:${toString cfg.settings.port}";
> +      };
> +      serviceConfig = {
> +        ExecStart = "${lib.Exe cfg.package}";

```suggestion
        ExecStart = lib.Exe cfg.package;
```
