From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sat, 10 Feb 2024 16:45:42 +0000
Message-ID: <287565.rc1485196225@nixpkgs.nixlore.dev>
In-Reply-To: <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1485196225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pingvin-share.nix b/nixos/modules/services/web-apps/pingvin-share.nix
> @@ -0,0 +1,233 @@
> [...]
> +  cfg = config.services.pingvin-share;
> +  inherit (lib) mkOption mdDoc mkEnableOption mkIf mkPackageOptionMD types;
> +in
> +
> +{
> +  options = {
> +    services.pingvin-share = {
> +      enable = mkEnableOption (mdDoc "Pingvin Share, a self-hosted file sharing platform and an alternative for WeTransfer.");

```suggestion
      enable = mkEnableOption (mdDoc "Pingvin Share, a self-hosted file sharing platform");
```
the dot is already added by mkEnableOption. Also mentioning everywhere that the software is similar to WeTransfer is IMO unecessary and removes the own character of the software even if it very similar to wetransfer. We can keep it if you want, though.
