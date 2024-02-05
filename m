From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Mon, 05 Feb 2024 16:17:34 +0000
Message-ID: <275730.rc1478506328@nixpkgs.nixlore.dev>
In-Reply-To: <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1478506328
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ctrld.nix b/nixos/tests/ctrld.nix
> @@ -0,0 +1,21 @@
> [...]
> +      services.ctrld.enable = true;
> +    };
> +  };
> +
> +  # https://github.com/Control-D-Inc/ctrld#basic-run-mode
> +  testScript = ''
> +    client.wait_for_unit("ctrld")
> +    client.wait_until_succeeds("dig verify.controld.com @client +short")

from ofborg:
```
> Exception: action timed out after 900 seconds
```

likely fix:

```suggestion
    client.wait_until_succeeds("dig verify.controld.com @127.0.0.1 +short")
```

For `client` to work, ctrld may need to be listening on `0.0.0.0`
