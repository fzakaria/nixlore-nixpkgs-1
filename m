From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/corteza: init, nixosTests.corteza: init
Date: Sat, 28 Jun 2025 15:31:43 +0000
Message-ID: <420428.rc2173356139@nixpkgs.nixlore.dev>
In-Reply-To: <420428.rc2171419918@nixpkgs.nixlore.dev>
References: <420428@nixpkgs.nixlore.dev> <420428.rc2171419918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420428#discussion_r2173356139
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/corteza.nix b/nixos/tests/corteza.nix
> @@ -0,0 +1,49 @@
> [...]
> +      };
> +
> +      systemd.services.corteza = {
> +        requires = [ "postgresql.service" ];
> +        after = [ "postgresql.service" ];
> +      };
> +
> +      services.postgresql = {

> I'd need to learn how to configure a database with NixOS and all the caveats that come with it

This is not true, one certainly could have a Docker container for the database while using this NixOS module.

In my opinion, NixOS users, especially those who are writing configurations, should have some knowledge on how to set up dependencies and be ready to face these problems due to the nature of NixOS.  This shouldn't be hard anyway as they need to read documentation even to just use it.

The user can certainly check out the tests to find out what to do, which is better as it's decoupled from the modules while still being constantly tested.

Besides user knowledge, including these configurations will make each module contain rather irrelevant database configurations (sometimes for many type of databases).  Actual deployments could involve managing database instances in clusters spanning over multiple nodes and our example will very likely be insufficient.

That being said, I do understand similar practices in NGIpkgs as we probably have a different goal, and we can resolve this through a demo VM there.
