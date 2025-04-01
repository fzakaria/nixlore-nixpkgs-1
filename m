From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Apr 2025 23:24:59 +0000
Message-ID: <388463.rc2023798476@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2023777147@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2023777147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2023798476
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

Actually, hm, maybe keep these if you use them to influence other values in the module and not just purely for inserting into the config file.
