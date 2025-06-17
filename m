From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 10:54:28 +0000
Message-ID: <388463.rc2151961517@nixpkgs.nixlore.dev>
In-Reply-To: <388463.r2934923152@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.r2934923152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151961517
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot_fts_xapian/generic.nix b/pkgs/by-name/do/dovecot_fts_xapian/generic.nix
> @@ -0,0 +1,67 @@
> [...]
> +  postPatch = ''
> +    mkdir dovecot
> +    echo "$(< ${dovecot}/lib/dovecot/dovecot-config)" > dovecot/dovecot-config
> +    substituteInPlace dovecot/dovecot-config --replace-fail "dovecot_moduledir=${dovecot}/lib/dovecot/modules" "dovecot_moduledir=${placeholder "out"}/lib/dovecot/modules"
> +  '';
> +
> +  preConfigure = ''
> +    export PANDOC=false

Does this have to be an env var, or can we use `configureFlags` to pass a CLI flag?
