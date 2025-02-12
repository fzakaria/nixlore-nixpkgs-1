From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 13:30:20 +0000
Message-ID: <378966.rc1952651646@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1951860332@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1951860332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1952651646
X-GitHub-Login: Erethon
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

Rewrote this in a less ambigious way now that there's only a single token for this user.
