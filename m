From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Fri, 19 Jan 2024 16:12:21 +0000
Message-ID: <275730.rc1459268977@nixpkgs.nixlore.dev>
In-Reply-To: <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1459268977
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ctrld.nix b/nixos/tests/ctrld.nix
> @@ -0,0 +1,25 @@
> [...]
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ arthsmn ];
> +  };
> +
> +  nodes = {
> +    machine = { pkgs, ... }: {
> +      environment.systemPackages = [ pkgs.dig ];
> +    };

unused?

Either test something like `machine.wait_until_succeeds("dig verify.controld.com @client +short")` or

```suggestion
```
