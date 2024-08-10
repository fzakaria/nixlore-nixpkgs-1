From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/services/mail: add protonmail-bridge service
Date: Sat, 10 Aug 2024 23:05:14 +0000
Message-ID: <332593.rc1712795803@nixpkgs.nixlore.dev>
In-Reply-To: <332593.patch.45b7c17ba58f@nixpkgs.nixlore.dev>
References: <332593@nixpkgs.nixlore.dev> <332593.patch.45b7c17ba58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332593#discussion_r1712795803
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/protonmail-bridge.nix b/nixos/modules/services/mail/protonmail-bridge.nix
> @@ -0,0 +1,42 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.user.services.protonmail-bridge = {
> +      description = "protonmail bridge";
> +      wantedBy = [ "graphical-session.target" ];
> +      after = [ "graphical-session.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/protonmail-bridge --noninteractive --log-level debug";

```suggestion
        ExecStart = "${lib.getExe cfg.package} --noninteractive";
```
