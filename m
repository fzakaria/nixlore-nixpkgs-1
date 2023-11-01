From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 01 Nov 2023 00:17:28 +0000
Message-ID: <264593.rc1378276239@nixpkgs.nixlore.dev>
In-Reply-To: <264593.patch.9707745cf8af@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.patch.9707745cf8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1378276239
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
> @@ -0,0 +1,60 @@
> [...]
> +  options.services.ntpd-rs = {
> +    enable = lib.mkEnableOption "Network Time Service (ntpd-rs)";
> +    metrics.enable = lib.mkEnableOption "ntpd-rs Prometheus Metrics Exporter";
> +    useNetworkingTimeServers = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;
> +      description = lib.mdDoc ''
> +        Use source time servers from NixOS option networking.timeServers in config.

```suggestion
        Use source time servers from {var}`networking.timeServers` in config.
```
