From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/db-rest: init
Date: Tue, 16 Apr 2024 14:22:10 +0000
Message-ID: <268133.rc1567454674@nixpkgs.nixlore.dev>
In-Reply-To: <268133.patch.8785ef0a2d4d@nixpkgs.nixlore.dev>
References: <268133@nixpkgs.nixlore.dev> <268133.patch.8785ef0a2d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268133#discussion_r1567454674
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/db-rest.nix b/nixos/tests/db-rest.nix
> @@ -0,0 +1,107 @@
> [...]
> +    with subtest("db-rest redis with TCP socket"):
> +      database.wait_for_unit("redis-db-rest.service")
> +      database.wait_for_open_port(31638)
> +
> +      serverWithTcp.wait_for_unit("db-rest.service")
> +      serverWithTcp.wait_for_open_port(3000)
> +
> +      client.succeed("curl --fail --get http://192.168.2.11:3000/stations --data-urlencode 'query=Köln Hbf' | jq -r '.\"8000207\".name' | grep 'Köln Hbf'")

Maybe ensure `curl` is in `environment.systemPackages`? Not sure how much it realisticially matters
