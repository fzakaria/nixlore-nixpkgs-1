From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Sun, 03 Aug 2025 18:48:08 +0000
Message-ID: <420043.rc2250091485@nixpkgs.nixlore.dev>
In-Reply-To: <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2250091485
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -4,16 +4,260 @@
> [...]
> +    // (lib.mapAttrs' (
> +      plugin_name: plugin_specific_config_value:
> +      lib.nameValuePair "audit/audisp-${plugin_name}.conf" {
> +        text = prepareConfigText plugin_specific_config_value.config;
> +      }
> +    ) (lib.filterAttrs (_: v: v.config != null) cfg.plugins));
> +
> +    security.auditd.plugins = {

Be aware of overriding parts of this config. The way config is merged based on it's priority is no t immediately obvious. See https://github.com/NixOS/nixpkgs/pull/285114

There is no action you can take right now but when this module is used, this might come up in the future.
