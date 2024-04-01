From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/castopod: updated nixos test and module
Date: Mon, 01 Apr 2024 07:09:26 +0000
Message-ID: <292835.rc1546036200@nixpkgs.nixlore.dev>
In-Reply-To: <292835.patch.1bd3ab39c4f6@nixpkgs.nixlore.dev>
References: <292835@nixpkgs.nixlore.dev> <292835.patch.1bd3ab39c4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292835#discussion_r1546036200
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/castopod.nix b/nixos/modules/services/web-apps/castopod.nix
> @@ -120,13 +145,13 @@ in
>          sslEnabled = with config.services.nginx.virtualHosts.${cfg.localDomain}; addSSL || forceSSL || onlySSL || enableACME || useACMEHost != null;
>          baseURL = "http${lib.optionalString sslEnabled "s"}://${cfg.localDomain}";
>        in
> -      lib.mapAttrs (name: lib.mkDefault) {
> +      lib.mapAttrs (_name: lib.mkDefault) {

```suggestion
      lib.mapAttrs (_: lib.mkDefault) {
```

This may also work. (optional)
