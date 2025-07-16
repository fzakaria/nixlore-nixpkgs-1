From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Wed, 16 Jul 2025 12:33:01 +0000
Message-ID: <399266.rc2210252156@nixpkgs.nixlore.dev>
In-Reply-To: <399266.patch.50b7400d9343@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev> <399266.patch.50b7400d9343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#discussion_r2210252156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/overseerr.nix b/nixos/tests/overseerr.nix
> @@ -0,0 +1,19 @@
> [...]
> +      services.overseerr.enable = true;
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("overseerr.service")
> +    machine.wait_for_open_port(5055)
> +
> +    machine.succeed("curl --fail http://localhost:5055/api/v1/status | jq")

Can we match some string which indicates that things where successfull?
