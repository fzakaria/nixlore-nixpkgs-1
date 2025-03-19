From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 19 Mar 2025 12:22:08 +0000
Message-ID: <388463.rc2003200919@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc1999442836@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc1999442836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2003200919
X-GitHub-Login: SuperSandro2000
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

> this one doesn't substitute in place, it redirects the `sed` output to a new file that we then use in `configureFlags`

I missed that. Maybe we can use cp and then substituteInPlace? I think we really want to abort the build if the replacement fails instead of quietly continuing
