From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sun, 27 Jul 2025 19:13:36 +0000
Message-ID: <424188.rc2234104751@nixpkgs.nixlore.dev>
In-Reply-To: <424188.patch.4dfe211a7de9@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.patch.4dfe211a7de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2234104751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rustical.nix b/nixos/tests/rustical.nix
> @@ -0,0 +1,20 @@
> [...]
> +    };
> +
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("rustical.service")
> +    machine.wait_for_open_port(4000)
> +    machine.succeed("curl --fail http://localhost:4000")

Can we check the output for some well known value?
