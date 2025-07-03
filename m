From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/vaultwarden-litestream: init
Date: Thu, 03 Jul 2025 07:25:54 +0000
Message-ID: <421944.rc2182059998@nixpkgs.nixlore.dev>
In-Reply-To: <421944.patch.79b7b996a6f6@nixpkgs.nixlore.dev>
References: <421944@nixpkgs.nixlore.dev> <421944.patch.79b7b996a6f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944#discussion_r2182059998
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden-litestream.nix b/nixos/tests/vaultwarden-litestream.nix
> @@ -0,0 +1,181 @@
> [...]
> +      response = machine.succeed("curl -s http://localhost:8000/api/config")
> +      config = json.loads(response)
> +      assert config["version"] is not None, "Vaultwarden should be running"
> +      print(f"Vaultwarden version: {config['version']}")
> +      
> +      # Verify database exists and has proper permissions
> +      machine.succeed("test -f /var/lib/vaultwarden/db.sqlite3")
> +      perms = machine.succeed("stat -c '%a %U:%G' /var/lib/vaultwarden/db.sqlite3").strip()

Do you want to do anything with `perms`?
