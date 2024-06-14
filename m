From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Fri, 14 Jun 2024 22:55:09 +0000
Message-ID: <319516.rc1640423282@nixpkgs.nixlore.dev>
In-Reply-To: <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1640423282
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -309,16 +357,34 @@ let
> [...]
> +          ${lib.optionalString (upgradePathPrefix != null)      "--http-upgrade-path-prefix ${lib.escapeShellArg upgradePathPrefix}"} \
> +          ${lib.optionalString (tlsSNI != null)                 "--tls-sni-override ${lib.escapeShellArg tlsSNI}"} \
> +          ${lib.optionalString tlsVerifyCertificate             "--tls-verify-certificate"} \
> +          ${lib.optionalString (websocketPingInterval != null)  "--websocket-ping-frequency-sec ${lib.escapeShellArg (toString websocketPingInterval)}"} \
> +          ${lib.optionalString (upgradeCredentials != null)     "--http-upgrade-credentials ${lib.escapeShellArg upgradeCredentials}"} \
> +          ${attrsToArgs extraArgs} \
> +          ${lib.escapeShellArg connectTo}
> +      '';

How about this?

```suggestion
      script = with clientCfg; ''
        ${lib.getExe package} client ${lib.cli.toGNUCommandLineShell { } (
          lib.recursiveUpdate
          {
            local-to-remote = localToRemote;
            remote-to-local = remoteToLocal;
            http-headers = lib.mapAttrsToList (n: v: "${n}:${v}") customHeaders;
            http-proxy = httpProxy;
            socket-so-mark = soMark;
            http-upgrade-path-prefix = upgradePathPrefix;
            tls-sni-override = tlsSNI;
            tls-verify-certificate = tlsVerifyCertificate;
            websocket-ping-frequency-sec = wecsocketPingInterval;
            http-upgrade-credentials = upgradeCredentials;
          }
          extraAttrs
        )} ${lib.escapeShellArg connectTo}
      '';
```
