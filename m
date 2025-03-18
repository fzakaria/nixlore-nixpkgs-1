From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 18 Mar 2025 07:56:32 +0000
Message-ID: <388463.rc2000412407@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc1999442836@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc1999442836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2000412407
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot_fts_xapian/generic.nix b/pkgs/by-name/do/dovecot_fts_xapian/generic.nix
> @@ -0,0 +1,67 @@
> [...]
> +    autoreconfHook
> +    pkg-config
> +  ];
> +
> +  # patching dovecot_moduledir in ${dovecot}/lib/dovecot/dovecot-config to point to $out/lib/dovecot/modules instead of ${dovecot}/lib/dovecot/modules
> +  postPatch = ''
> +    mkdir dovecot
> +    sed "s&dovecot_moduledir=${dovecot}/lib/dovecot/modules&dovecot_moduledir=${placeholder "out"}/lib/dovecot/modules&" ${dovecot}/lib/dovecot/dovecot-config > dovecot/dovecot-config

putting this here so I don't forget: `"--with-dovecot=/build/source/dovecot"` in `configureFlags` can probably be replaced with `"--with-dovecot=$(pwd)/dovecot"`
