From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 01:12:02 +0000
Message-ID: <345940.rc1785504139@nixpkgs.nixlore.dev>
In-Reply-To: <345940.patch.deff7f841d91@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.patch.deff7f841d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1785504139
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/authentik.nix b/nixos/tests/web-apps/authentik.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +    testScript = ''
> +      machine.succeed("mkdir -p /run/secrets ; echo \"AUTHENTIK_SECRET_KEY=$(openssl rand -base64 60 | tr -d '\n')\" > /run/secrets/authentik ; echo \"AUTHENTIK_BOOTSTRAP_PASSWORD=admin\" >> /run/secrets/authentik")
> +
> +      machine.wait_for_unit("authentik-server.service")
> +
> +      machine.wait_for_open_port(9000)
> +      machine.wait_until_succeeds("curl --fail http://localhost:9000/", 100)

A better test would be to wait for `/api/v3/root/config/` to return 200. No auth needed for that endpoint
