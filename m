From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Thu, 27 Jun 2024 11:09:16 +0000
Message-ID: <322815.rc1656945168@nixpkgs.nixlore.dev>
In-Reply-To: <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1656945168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fedimintd.nix b/nixos/tests/fedimintd.nix
> @@ -0,0 +1,34 @@
> [...]
> +  testScript = { nodes, ... }: ''
> +    start_all()
> +
> +    machine.wait_for_unit("fedimintd-mainnet.service")
> +    machine.wait_for_open_port(${toString nodes.machine.services.fedimintd.mainnet.api.port})
> +  '';
> +}
> +

There is one new line to many here 😅
