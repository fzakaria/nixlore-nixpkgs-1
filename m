From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-away: init module
Date: Tue, 29 Jul 2025 12:16:54 +0000
Message-ID: <414594.rc2239618348@nixpkgs.nixlore.dev>
In-Reply-To: <414594.patch.48d1e4c31ddb@nixpkgs.nixlore.dev>
References: <414594@nixpkgs.nixlore.dev> <414594.patch.48d1e4c31ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414594#discussion_r2239618348
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-away.nix b/nixos/modules/services/networking/go-away.nix
> @@ -0,0 +1,257 @@
> [...]
> +                          tls-certificate = lib.mkOption {
> +                            type = types.nullOr types.str;
> +                            default =
> +                              if config.tlsCertificate != null then
> +                                "/run/credentials/${instanceName name}.service/tlsCertificate"
> +                              else
> +                                null;
> +                            readOnly = true;

```suggestion
```
It would be better to allow overriding these.
