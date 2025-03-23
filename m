From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Sun, 23 Mar 2025 20:53:41 +0000
Message-ID: <355716.rc2009249508@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.662685a42111@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.662685a42111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2009249508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,302 @@
> [...]
> +
> +        ${lib.optionalString (cfg.settings.scheme.cert_file != null) ''
> +          export ALIST_CERT_FILE="''${CREDENTIALS_DIRECTORY}/tls-cert"
> +        ''}
> +        ${lib.optionalString (cfg.settings.scheme.key_file != null) ''
> +          export ALIST_KEY_FILE="''${CREDENTIALS_DIRECTORY}/tls-key"
> +        ''}
> +      '';

```suggestion
      '' + lib.optionalString (cfg.settings.scheme.cert_file != null) ''
        export ALIST_CERT_FILE="''${CREDENTIALS_DIRECTORY}/tls-cert"
      '' +  lib.optionalString (cfg.settings.scheme.key_file != null) ''
        export ALIST_KEY_FILE="''${CREDENTIALS_DIRECTORY}/tls-key"
      '';
```

Why don't we set the variables in Environment instead?
