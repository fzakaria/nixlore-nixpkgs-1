From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Sun, 01 Jun 2025 17:28:37 +0000
Message-ID: <412668.rc2119363794@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2119363794
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,149 @@
> [...]
> +  ...
> +}:
> +let
> +  cfg = config.services.librechat;
> +  configFile = pkgs.writeTextFile {
> +    name = "librechat.yaml";
> +    text = lib.generators.toYAML { } cfg.settings;
> +  };

```suggestion
  format = pkgs.formats.yaml:
  configFile = format.generate "librechat.yaml" cfg.settings;
```
