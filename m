From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Thu, 26 Sep 2024 18:03:37 +0000
Message-ID: <344039.rc1777535097@nixpkgs.nixlore.dev>
In-Reply-To: <344039.rc1775979913@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev> <344039.rc1775979913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#discussion_r1777535097
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/buildPostgresExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresExtension.nix
> @@ -0,0 +1,66 @@
> [...]
> +    "DESTDIR=${placeholder "out"}"
> +  ] ++ prevAttrs.installFlags or [ ];
> +
> +  postInstall =
> +    ''
> +      # DESTDIR + pg_config install the files into
> +      # /nix/store/<extension>/nix/store/<postgresql>/...
> +      # We'll now remove the /nix/store/<postgresql> part:

I wrote a small book about it it as a comment ;).

Looking forwad to reading this again in a few months when I have forgotten about all of this.
