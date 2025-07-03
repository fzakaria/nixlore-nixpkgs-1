From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/vaultwarden-litestream: init
Date: Thu, 03 Jul 2025 07:24:07 +0000
Message-ID: <421944.rc2182055213@nixpkgs.nixlore.dev>
In-Reply-To: <421944.patch.79b7b996a6f6@nixpkgs.nixlore.dev>
References: <421944@nixpkgs.nixlore.dev> <421944.patch.79b7b996a6f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944#discussion_r2182055213
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden-litestream.nix b/nixos/tests/vaultwarden-litestream.nix
> @@ -0,0 +1,181 @@
> [...]
> +      # Create a backup of the restored database for comparison
> +      machine.succeed("sqlite3 /var/lib/vaultwarden/db.sqlite3 '.backup /tmp/restored-backup.db'")
> +      restored_checksum = machine.succeed("sha256sum /tmp/restored-backup.db | cut -d' ' -f1").strip()
> +      print(f"Restored database checksum: {restored_checksum}")
> +      
> +      # Verify data integrity
> +      assert original_checksum == restored_checksum, f"Data integrity check failed: {original_checksum} != {restored_checksum}"
> +      print("Data integrity verified - checksums match")

```suggestion
```
Use a subtest instead if you want.
