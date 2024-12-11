From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: Add finalPackage attribute
Date: Wed, 11 Dec 2024 22:01:03 +0000
Message-ID: <364261.rc1881061437@nixpkgs.nixlore.dev>
In-Reply-To: <364261.rc1880655815@nixpkgs.nixlore.dev>
References: <364261@nixpkgs.nixlore.dev> <364261.rc1880655815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364261#discussion_r1881061437
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -113,6 +113,17 @@ in
> [...]
> +        readOnly = true;
> +        default = postgresql;
> +        defaultText = "with config.services.postgresql; package.withPackages extensions";
> +        description = ''
> +          The postgresql package that will effectively be used in the system.
> +          It consists of the base package with plugins applied to it.
> +        '';
> +      };

Assuming you're talking about `internal = true;`: I think it's valuable to have this option in the manual since it's explicitly supposed to be used by people (I stumbled upon this while fixing the postgresql upgrade code at work e.g.) and thus should be documented.

EDIT: oh right, we have both `internal` and `visible`, just checked that I didn't misremember and indeed, both have the effect that an option doesn't appear in the manual. Anyways, I think my point still stands.
