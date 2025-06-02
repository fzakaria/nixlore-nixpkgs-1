From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Mon, 02 Jun 2025 11:14:53 +0000
Message-ID: <412668.rc2120828656@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2120828656
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,157 @@
> [...]
> +in
> +{
> +  options.services.librechat = {
> +    enable = lib.mkEnableOption "Whether to enable the LibreChat server.";
> +    package = lib.mkPackageOption pkgs "librechat" { };
> +    openFirewall = lib.mkEnableOption "Whether to open the port in the firewall.";
> +    logDir = lib.mkOption {
> +      type = lib.types.str;

```suggestion
      type = lib.types.path;
```
