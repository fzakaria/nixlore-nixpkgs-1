From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Apr 2025 22:53:58 +0000
Message-ID: <388463.rc2023777147@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2023777147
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

These can just be settings.dovecot_config_version and settings.dovecot_storage_version. If you want to give them an explicit description, you can still do that if you make settings a submodule with freeformType = settingsType.
