From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Sun, 03 Aug 2025 18:13:27 +0000
Message-ID: <420043.rc2250081319@nixpkgs.nixlore.dev>
In-Reply-To: <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2250081319
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -4,16 +4,260 @@
> [...]
> +    # setting this to anything other than /etc/audit/plugins.d will break, so we pin it here
> +    security.auditd.config.plugin_dir = "/etc/audit/plugins.d";
> +
> +    environment.etc = {
> +      "audit/auditd.conf".text = prepareConfigText cfg.config;
> +    }
> +    // (lib.mapAttrs' (
> +      plugin_name: plugin_definition_config_value:

etc. etc.

```suggestion
      pluginName: pluginDefinitionConfigValue:
```
