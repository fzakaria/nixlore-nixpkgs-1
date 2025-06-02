From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Mon, 02 Jun 2025 12:35:35 +0000
Message-ID: <412668.rc2121020665@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2121020665
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,159 @@
> [...]
> +  exportCredentials = n: _: ''export ${n}="$(${pkgs.systemd}/bin/systemd-creds cat ${n}_FILE)"'';
> +  exportAllCredentials = vars: lib.concatStringsSep "\n" (lib.mapAttrsToList exportCredentials vars);
> +  transformCredential = n: v: "${n}_FILE:${v}";
> +  getLoadCredentialList = lib.mapAttrsToList transformCredential cfg.credentials;
> +in
> +{
> +  options.services.librechat = {
> +    enable = lib.mkEnableOption "the LibreChat server.";

There's already a period included also
```suggestion
    enable = lib.mkEnableOption "the LibreChat server";
```
