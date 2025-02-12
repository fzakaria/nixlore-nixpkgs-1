From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 01:45:24 +0000
Message-ID: <378966.rc1951860332@nixpkgs.nixlore.dev>
In-Reply-To: <378966.patch.4d68e0da82ce@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.patch.4d68e0da82ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1951860332
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-alertmanager.nix b/nixos/tests/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,190 @@
> [...]
> +                  sqlite-utils
> +                ];
> +              }
> +              ''
> +                import sqlite3
> +                con = sqlite3.connect("/var/lib/matrix-synapse/homeserver.db")
> +                cur = con.cursor()
> +                cur.execute("update access_tokens set token='faketoken' where id = 2")

nit: Any chance we could write this query using the username instead of a hardcoded id? (I don't know the schema of this database at all, feel free to discard if this is too complicated)
