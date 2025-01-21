From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/automx2: multi-domain support, service improvements, configurability
Date: Tue, 21 Jan 2025 15:52:44 +0000
Message-ID: <370074.rc1923976265@nixpkgs.nixlore.dev>
In-Reply-To: <370074.patch.89aa3123ed96@nixpkgs.nixlore.dev>
References: <370074@nixpkgs.nixlore.dev> <370074.patch.89aa3123ed96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370074#discussion_r1923976265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
> @@ -152,62 +152,109 @@ in
> [...]
> +              name = "autoconfig.${domain}";
> +              value = {
> +                enableACME = true;
> +                forceSSL = true;
> +                serverAliases = [ "autodiscover.${domain}" ];
> +                locations = {
> +                  "/".proxyPass = "http://127.0.0.1:${toString cfg.port}/";
> +                  # TODO: verify this actually blocks external requests due to the current IP/proxy issue?

```suggestion
```
it does, see https://autoconfig.c3d2.de/initdb

as long as your not chaining proxies.
