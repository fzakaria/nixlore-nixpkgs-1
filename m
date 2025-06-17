From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 10:52:17 +0000
Message-ID: <388463.rc2151957266@nixpkgs.nixlore.dev>
In-Reply-To: <388463.r2934923152@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.r2934923152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151957266
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot_fts_xapian/generic.nix b/pkgs/by-name/do/dovecot_fts_xapian/generic.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  # patching dovecot_moduledir in ${dovecot}/lib/dovecot/dovecot-config to point to $out/lib/dovecot/modules instead of ${dovecot}/lib/dovecot/modules
> +  # context: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2722222944
> +  postPatch = ''
> +    mkdir dovecot
> +    echo "$(< ${dovecot}/lib/dovecot/dovecot-config)" > dovecot/dovecot-config
> +    substituteInPlace dovecot/dovecot-config --replace-fail "dovecot_moduledir=${dovecot}/lib/dovecot/modules" "dovecot_moduledir=${placeholder "out"}/lib/dovecot/modules"

IMO this is long enough to consider breaking the lines:

```suggestion
    substituteInPlace dovecot/dovecot-config \
      --replace-fail "dovecot_moduledir=${dovecot}/lib/dovecot/modules" "dovecot_moduledir=${placeholder "out"}/lib/dovecot/modules"
```

or

```suggestion
    substituteInPlace dovecot/dovecot-config \
      --replace-fail "dovecot_moduledir=${dovecot}/lib/dovecot/modules" \
                     "dovecot_moduledir=${placeholder "out"}/lib/dovecot/modules"
```

At least, that'd be my preference unless you disagree.
