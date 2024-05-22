From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Wed, 22 May 2024 10:38:34 +0000
Message-ID: <310474.rc1609723586@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.1c77c14c21d4@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.1c77c14c21d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1609723586
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/todesk.nix b/nixos/modules/services/monitoring/todesk.nix
> @@ -0,0 +1,47 @@
> [...]
> +    services.todesk.enable = mkEnableOption "ToDesk daemon";
> +    services.todesk.user = mkOption { description = "Todesk daemon user"; type = types.str; };
> +
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf (cfg.enable) {

```suggestion
  config = mkIf cfg.enable {
```
