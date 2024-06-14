From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Fri, 14 Jun 2024 23:31:58 +0000
Message-ID: <319516.rc1640453796@nixpkgs.nixlore.dev>
In-Reply-To: <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1640453796
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -356,28 +422,43 @@ in {
> [...]
> +      (lib.mapAttrs' generateClientUnit (lib.filterAttrs (n: v: v.enable) cfg.clients));
> +
> +    assertions =
> +      (lib.mapAttrsToList
> +        (name: serverCfg: {
> +          assertion =
> +            !(serverCfg.useACMEHost != null &&
> +            (serverCfg.tlsCertificate != null || serverCfg.tlsKey != null));

The fact that a certificate needs a key is an implementation detail from the perspective of the intent behind this assertion. I'm also a bit uncertain if this assertion should be here whenever `enableHttps = false`, it might make sense to prefix the assertion with `serverCfg.enableHttps -> <pred>`
```suggestion
            !(serverCfg.useACMEHost != null && serverCfg.tlsCertificate != null);
```
