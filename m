From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ping_exporter: init at 1.1.0
Date: Sat, 02 Dec 2023 23:42:54 +0000
Message-ID: <266283.rc1412896309@nixpkgs.nixlore.dev>
In-Reply-To: <266283.patch.5d85f0eee841@nixpkgs.nixlore.dev>
References: <266283@nixpkgs.nixlore.dev> <266283.patch.5d85f0eee841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266283#discussion_r1412896309
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ping.nix b/nixos/modules/services/monitoring/prometheus/exporters/ping.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # for the exporter's systemd service. One of
> +  # `serviceOpts.script` and `serviceOpts.serviceConfig.ExecStart`
> +  # has to be specified here. This will be merged with the default
> +  # service configuration.
> +  serviceOpts = {
> +    serviceConfig = {
> +      CapabilityBoundingSet = [ "CAP_NET_RAW" ];
> +      AmbientCapabilities = [ "CAP_NET_RAW" ];

```suggestion
  serviceOpts = {
    serviceConfig = {
      # ping-exporter needs `CAP_NET_RAW` to run as non root https://github.com/czerwonk/ping_exporter#running-as-non-root-user
      CapabilityBoundingSet = [ "CAP_NET_RAW" ];
      AmbientCapabilities = [ "CAP_NET_RAW" ];
```
we can add a comment here since it's non standard.
