From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 10:32:57 +0000
Message-ID: <388463.rc2151923365@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151923365
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
> @@ -0,0 +1,220 @@
> [...]
> +      patchShebangs src/lib-smtp/test-bin/*.sh
> +      sed -i -s -E 's!\bcat\b!${coreutils}/bin/cat!g' src/lib-smtp/test-bin/*.sh
> +
> +      patchShebangs src/config/settings-get.pl
> +    ''
> +    + (
> +      let
> +        filePath =

It might be more readable to have this let block after the `postPatch =` binding, instead of halfway through the string?

If so, rename `filePath` to something like `passwordTestFile`.
