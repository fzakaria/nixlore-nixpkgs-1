From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 18:17:07 +0000
Message-ID: <399627.rc2050960472@nixpkgs.nixlore.dev>
In-Reply-To: <399627.patch.d237673ba4c2@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.patch.d237673ba4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2050960472
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/livekit.nix b/nixos/modules/services/networking/livekit.nix
> @@ -0,0 +1,130 @@
> [...]
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      allowedTCPPorts = [
> +        cfg.port
> +      ];
> +      allowedUDPPortRanges = [
> +        {
> +          from = cfg.rtc.port_range_start;
> +          to = cfg.rtc.port_range_end;

```suggestion
          from = cfg.settings.rtc.port_range_start;
          to = cfg.settings.rtc.port_range_end;
```
