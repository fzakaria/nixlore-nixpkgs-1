From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Fri, 04 Apr 2025 10:27:14 +0000
Message-ID: <388463.rc2028552067@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2023777147@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2023777147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2028552067
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -272,22 +198,131 @@ let
> [...]
> +      default =
> +        if versionAtLeast (lib.versions.majorMinor cfg.package.version) "2.4" then
> +          cfg.package.version
> +        else
> +          null;
> +      type = with lib.types; nullOr str;
> +      description = "Dovecot storage file format version, uses the same versioning as Dovecot.";
> +    };

It's not. You should exclusively read from cfg.settings regardless when generating the config file and you need to handle what happens when they are set in cfg.settings anyway.

```nix
let
  configVersion = cfg.settings.dovecot_config_version or null;
  storageVersion = cfg.settings.dovecot_storage_version or null;
  remainingSettings = builtins.removeAttrs cfg.settings ["dovecot_config_version" "dovecot_storage_version"];
in ''
  ${optionalString (configVersion != null) (formatKeyValue "" "dovecot_config_version" configVersion)}
  ${optionalString (storageVersion != null) (formatKeyValue "" "dovecot_storage_version" storageVersion)}
  ${toDoveConf remainingSettings}
''
```

You don't have to put dovecot_storage_version at the top anyway, it can just be sorted normally, so this would just be down to dovecot_config_version.
