From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 10:50:47 +0000
Message-ID: <388463.rc2151954485@nixpkgs.nixlore.dev>
In-Reply-To: <388463.r2934923152@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.r2934923152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151954485
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot_fts_xapian/generic.nix b/pkgs/by-name/do/dovecot_fts_xapian/generic.nix
> @@ -0,0 +1,67 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  # patching dovecot_moduledir in ${dovecot}/lib/dovecot/dovecot-config to point to $out/lib/dovecot/modules instead of ${dovecot}/lib/dovecot/modules
> +  # context: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2722222944
> +  postPatch = ''
> +    mkdir dovecot
> +    echo "$(< ${dovecot}/lib/dovecot/dovecot-config)" > dovecot/dovecot-config

Why do we need to print the contents to the dest file?

`echo "$(< file)"` is just `cat file`, right? And `cat file > otherfile` is (effectively) just a copy operation.

Can't we just do something like:
```suggestion
    install -m 644 ${dovecot}/lib/dovecot/dovecot-config dovecot
```
?
