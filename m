From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/vaultwarden-litestream: init
Date: Fri, 25 Jul 2025 21:25:34 +0000
Message-ID: <421944.rc2232035023@nixpkgs.nixlore.dev>
In-Reply-To: <421944.rc2182058258@nixpkgs.nixlore.dev>
References: <421944@nixpkgs.nixlore.dev> <421944.rc2182058258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944#discussion_r2232035023
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden-litestream.nix b/nixos/tests/vaultwarden-litestream.nix
> @@ -0,0 +1,181 @@
> [...]
> +      config = json.loads(response)
> +      assert config["version"] is not None, "Vaultwarden should be running"
> +      print(f"Vaultwarden version: {config['version']}")
> +      
> +      # Verify database exists and has proper permissions
> +      machine.succeed("test -f /var/lib/vaultwarden/db.sqlite3")
> +      perms = machine.succeed("stat -c '%a %U:%G' /var/lib/vaultwarden/db.sqlite3").strip()
> +      print(f"Database permissions: {perms}")

done
