From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 26 Nov 2024 15:30:21 +0000
Message-ID: <332699.rc1858759816@nixpkgs.nixlore.dev>
In-Reply-To: <332699.patch.32652d808d08@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.patch.32652d808d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1858759816
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/libeufin/module.nix b/nixos/modules/services/finance/libeufin/module.nix
> @@ -0,0 +1,29 @@
> [...]
> +in
> +
> +{
> +  options.services.libeufin = {
> +    configFile = lib.mkOption {
> +      internal = true;
> +      default = settingsFormat.generate "generated-libeufin.conf" cfg.settings;
> +    };

Commonly one would put this in a let-block.

```
let
  cfg = config.services.libeufin;
  format = pkgs.formats.ini { };
  configFile = format.generate "generated-libeufin.conf" cfg.settings;
in
```

Using the module system and `internal` to store variables like this is a pattern readers would immediately get very suspicious about.
