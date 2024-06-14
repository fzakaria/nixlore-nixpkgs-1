From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Fri, 14 Jun 2024 23:02:19 +0000
Message-ID: <319516.rc1640427989@nixpkgs.nixlore.dev>
In-Reply-To: <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1640427989
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -228,44 +275,55 @@ let
> [...]
> +        ${lib.getExe package} \
> +          server \
> +          ${lib.concatMapStringsSep " " (restriction: ''--restrict-to ${lib.escapeShellArg (hostPortToString restriction)}'') restrictTo} \
> +          ${lib.optionalString (resolvedTlsCertificate != null) "--tls-certificate ${lib.escapeShellArg resolvedTlsCertificate}"} \
> +          ${lib.optionalString (resolvedTlsKey != null) "--tls-private-key ${lib.escapeShellArg resolvedTlsKey}"} \
> +          ${attrsToArgs extraArgs} \
> +          ${lib.escapeShellArg "${if enableHTTPS then "wss" else "ws"}://${hostPortToString listen}"}
> +      '';

```suggestion
      script = with serverCfg; ''
        ${lib.getExe package} server ${lib.cli.toGNUCommandLineShell { } (
          lib.recursiveUpdate
          {
            restrict-to = map hostPortToString restrictTo;
            tls-certificate = if useACMEHost != null
                              then "${certConfig.directory}/fullchain.pem"
                              else tlsCertificate;
            tls-private-key = if useACMEHost != null
                              then "${certConfig.directory}/key.pem"
                              else tlsKey;
          }
          extraAttrs
        )} ${lib.escapeShellArg "${if enableHTTPS then "wss" else "ws"}://${hostPortToString listen}"}
      '';
```
