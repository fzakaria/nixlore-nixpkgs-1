From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: default to port 0 for hosts other than lighthouse/relay
Date: Fri, 16 Feb 2024 00:18:06 +0000
Message-ID: <280836.rc1491816891@nixpkgs.nixlore.dev>
In-Reply-To: <280836.patch.32f56d726677@nixpkgs.nixlore.dev>
References: <280836@nixpkgs.nixlore.dev> <280836.patch.32f56d726677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280836#discussion_r1491816891
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -185,7 +201,15 @@ in
> [...]
> -        configFile = format.generate "nebula-config-${netName}.yml" settings;
> +        configFile = format.generate "nebula-config-${netName}.yml" (
> +          warnIf
> +            ((settings.lighthouse.am_lighthouse || settings.relay.am_relay) && settings.listen.port < 1)
> +            ''
> +              Nebula network '${netName}' is configured as a lighthouse or relay, and its port is ${builtins.toString settings.listen.port}.
> +              You will experience connectivity issues.
> +            ''

Would be helpful to include a link to the documentation about this: https://nebula.defined.net/docs/config/listen/#listenport

The connectivity issues are for a `port` of 0, so `< 1` is odd. Can `types.port` even be negative?
```suggestion
            ''
              Nebula network '${netName}' is configured as a lighthouse or relay, and its port is ${builtins.toString settings.listen.port}.
              You will likely experience connectivity issues: https://nebula.defined.net/docs/config/listen/#listenport
            ''
```
