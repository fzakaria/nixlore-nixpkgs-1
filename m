From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Thu, 03 Apr 2025 18:28:15 +0000
Message-ID: <388463.rc2027537012@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2023777147@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2023777147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2027537012
X-GitHub-Login: Jappie3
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

that + they need to be at the very top of the dovecot config file, which I think is easier when they are separate options like this
