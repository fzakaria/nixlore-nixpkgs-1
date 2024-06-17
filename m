From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Mon, 17 Jun 2024 13:34:08 +0000
Message-ID: <320060.rc1642827838@nixpkgs.nixlore.dev>
In-Reply-To: <320060.rc1642588546@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev> <320060.rc1642588546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#discussion_r1642827838
X-GitHub-Login: PatrickDaG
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

The actual content is rendered by the backend, so this return just a small standart nuxt page, which does not contain anything usefull to determin if it works as intended beyond being reachable.
I've explicitly set the port now.
