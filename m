From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sun, 18 Feb 2024 22:55:38 +0000
Message-ID: <287399.rc1493869013@nixpkgs.nixlore.dev>
In-Reply-To: <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1493869013
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,77 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.etc."logid.cfg".source =
> +      format.generate "logid.cfg" cfg.settings;
> +    systemd.services.logiops = {
> +      description = "Logitech Configuration Daemon";
> +      documentation = [ "https://github.com/PixlOne/logiops" ];
> +
> +      wantedBy = [ "graphical.target" ];

```suggestion
      wantedBy = [ "multi-user.target" ];
```
The mouse can be configured before the system is done booting and the display-manager has started. It's a nice sign of life.
