From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 01 Nov 2023 00:20:24 +0000
Message-ID: <264593.rc1378277435@nixpkgs.nixlore.dev>
In-Reply-To: <264593.patch.9707745cf8af@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.patch.9707745cf8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1378277435
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
> @@ -0,0 +1,60 @@
> +{ lib, config, pkgs, ... }:
> +
> +let
> +  cfg = config.services.ntpd-rs;
> +  configFile = pkgs.writers.writeTOML "ntpd-rs.toml" cfg.config;

We usually use the tools from `pkgs.formats` when specifying freeform settings like this. These freeform settings are usually also named `settings`, as specified in [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) (remember to edit this in the tests as well). I'll add some related comments further down.

```suggestion
  format = pkgs.formats.toml { };
  configFile = format.generate "ntpd-rs.toml" cfg.settings;
```
