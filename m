From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/vaultwarden-litestream: init
Date: Thu, 03 Jul 2025 07:23:13 +0000
Message-ID: <421944.rc2182053383@nixpkgs.nixlore.dev>
In-Reply-To: <421944.patch.79b7b996a6f6@nixpkgs.nixlore.dev>
References: <421944@nixpkgs.nixlore.dev> <421944.patch.79b7b996a6f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944#discussion_r2182053383
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden-litestream.nix b/nixos/tests/vaultwarden-litestream.nix
> @@ -0,0 +1,181 @@
> [...]
> +      machine.succeed("systemctl start litestream.service")
> +      machine.succeed("systemctl start vaultwarden.service")
> +      machine.wait_for_open_port(8000)
> +      
> +      # Verify the restored database contains our test user
> +      check_response = machine.succeed("""
> +        curl -s -X POST http://localhost:8000/identity/accounts/prelogin \
> +          -H "Content-Type: application/json" \

```suggestion
          --json \
```
