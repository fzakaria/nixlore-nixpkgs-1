From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Fri, 08 Nov 2024 05:39:00 +0000
Message-ID: <350645.rc1833729809@nixpkgs.nixlore.dev>
In-Reply-To: <350645.rc1833203463@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.rc1833203463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1833729809
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pds.nix b/nixos/modules/services/web-apps/pds.nix
> @@ -0,0 +1,177 @@
> [...]
> +# All defaults are from https://github.com/bluesky-social/pds/blob/8b9fc24cec5f30066b0d0b86d2b0ba3d66c2b532/installer.sh
> +{
> +  options.services.pds = {
> +    enable = mkEnableOption "pds";
> +
> +    package = mkPackageOption pkgs "pds" { };
> +
> +    environment = mkOption {

Well you could do something like https://github.com/NixOS/nixpkgs/blob/e818264fe227ad8861e0598166cf1417297fdf54/nixos/modules/services/cluster/rke2/default.nix#L255 where the settings names are the env vars and they can be added to the Environment automatically. Just in case there's additional env vars that we don't have that users may want to add. Then they could do the following:

```nix
...
services.pds.settings = {
  PDS_HOSTNAME = "example.com";
  PDS_PORT = 8000;
  PDS_DID_PLC_URL = "https://plc-mirror.example.com";
};
...
```
etc. While the names are uglier, this has precedent, see vaultwarden's freeform `config`(it should be `settings` but sadly, classic nixpkgs moment) allowing you to set things as either camelCase or UPPER_SNAKE_CASE but it autoconverts them at settings generation time(see the vaultwarden module for the conversion code there, it also uses env vars.

Just keeping things consistant like using a freeform `settings` option as defined by RFC 42 when possible is a good idea in my book as it reduces the already high mental energy needed to use Nix/NixOS.
