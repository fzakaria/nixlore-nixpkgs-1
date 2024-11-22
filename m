From: "kusold" <kusold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/couchdb: Add support for additional config files
Date: Fri, 22 Nov 2024 02:57:56 +0000
Message-ID: <358006.rc1853219574@nixpkgs.nixlore.dev>
In-Reply-To: <358006.patch.aed11df8a5bf@nixpkgs.nixlore.dev>
References: <358006@nixpkgs.nixlore.dev> <358006.patch.aed11df8a5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358006#discussion_r1853219574
X-GitHub-Login: kusold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/couchdb.nix b/nixos/modules/services/databases/couchdb.nix
> @@ -134,6 +151,13 @@ in {
>            Extra configuration. Overrides any other configuration.

I also don't know how you feel about converting `extraConfig` to be of type `attrs`, and then we can use `lib.generators.toINI {} cfg.extraConfg` to convert it.

It'd be a breaking change which is why I refrained from making it, but it feels more "nixy" to me.
