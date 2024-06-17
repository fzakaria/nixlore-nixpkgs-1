From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Mon, 17 Jun 2024 10:31:42 +0000
Message-ID: <320060.rc1642588546@nixpkgs.nixlore.dev>
In-Reply-To: <320060.patch.ea4107aba089@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev> <320060.patch.ea4107aba089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#discussion_r1642588546
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/homebox.nix b/nixos/tests/homebox.nix
> @@ -0,0 +1,19 @@
> [...]
> +    nodes.machine = {
> +      services.homebox.enable = true;
> +    };
> +    testScript = ''
> +      machine.wait_for_unit("homebox.service")
> +      machine.wait_for_open_port(7745)
> +
> +      out = machine.succeed("curl --fail -X GET 'http://localhost:7745/'")

You're not using the output.

```suggestion
      machine.succeed("curl --fail -X GET 'http://localhost:7745/'")
```
