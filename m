From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Thu, 04 Jan 2024 02:06:11 +0000
Message-ID: <274052.rc1441194695@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1803316313@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1803316313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1441194695
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,250 @@
> [...]
> +    systemd.services.draupnir = {
> +      description = "Draupnir - a moderation tool for Matrix";
> +      wants = [ "network-online.target" ] ++ optionals (cfg.pantalaimon.enable) [ "pantalaimon-draupnir.service" ];
> +      after = [ "network-online.target" "matrix-synapse.service" ] ++ optionals (cfg.pantalaimon.enable) [ "pantalaimon-draupnir.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = ''${pkgs.draupnir}/bin/draupnir'';

```suggestion
        ExecStart = lib.getExe draupnir;
```

This relies on `meta.mainProgram`.
