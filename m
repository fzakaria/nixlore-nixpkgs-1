From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/espeakup: init
Date: Wed, 01 Jan 2025 12:13:33 +0000
Message-ID: <357634.rc1900385751@nixpkgs.nixlore.dev>
In-Reply-To: <357634.patch.d24c70169c9a@nixpkgs.nixlore.dev>
References: <357634@nixpkgs.nixlore.dev> <357634.patch.d24c70169c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357634#discussion_r1900385751
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/accessibility/espeakup.nix b/nixos/modules/services/accessibility/espeakup.nix
> @@ -0,0 +1,41 @@
> [...]
> +      default = "en-gb";
> +      description = "Default voice for espeakup";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    boot.kernelModules = [ "speakup_soft" ];
> +    systemd.packages = [ pkgs.espeakup ];

```suggestion
    systemd.packages = [ cfg.package ];
```
