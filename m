From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Fri, 26 Jul 2024 21:41:29 +0000
Message-ID: <310474.rc1693628745@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.1c77c14c21d4@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.1c77c14c21d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1693628745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/todesk.nix b/nixos/modules/services/monitoring/todesk.nix
> @@ -0,0 +1,40 @@
> [...]
> +    systemd.services.todeskd = {
> +      description = "ToDesk Daemon Service";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" "nss-lookup.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        Environment = "LIBVA_DRIVER_NAME=iHD LIBVA_DRIVERS_PATH=${cfg.package}/opt/todesk/bin";

```suggestion
        Environment = [
          "LIBVA_DRIVER_NAME=iHD"
          "LIBVA_DRIVERS_PATH=${cfg.package}/opt/todesk/bin"
        ];
```
