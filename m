From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/corteza: init, nixosTests.corteza: init
Date: Sun, 29 Jun 2025 06:40:28 +0000
Message-ID: <420428.rc2173614475@nixpkgs.nixlore.dev>
In-Reply-To: <420428.rc2171419918@nixpkgs.nixlore.dev>
References: <420428@nixpkgs.nixlore.dev> <420428.rc2171419918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420428#discussion_r2173614475
X-GitHub-Login: eljamm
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

> In my opinion, NixOS users, especially those who are writing configurations, should have some knowledge on how to set up dependencies and be ready to face these problems due to the nature of NixOS. This shouldn't be hard anyway as they need to read documentation even to just use it.
> 
> The user can certainly check out the tests to find out what to do, which is better as it's decoupled from the modules while still being constantly tested.

Although this is true, we're trying to improve the experience for users, rather than be content with the status quo. That's why we're providing [usage examples and demos](https://ngi.nixos.org/) to users, and especially beginners who want to experience the power of Nix/NixOS firsthand **before** they decide to invest more time and effort learning it.

> Besides user knowledge, including these configurations will make each module contain rather irrelevant database configurations (sometimes for many type of databases). Actual deployments could involve managing database instances in clusters spanning over multiple nodes and our example will very likely be insufficient.
> 
> That being said, I do understand similar practices in NGIpkgs as we probably have a different goal, and we can resolve this through a demo VM there.

Yes, and remember that in NGIpkgs, examples should be self-contained, so if we don't abstract away this configuration in the module, we'll have to include it in the example, which could be a bit too much of a mental overhead for users. This said, it could also be argued that such configurations will give users a better idea of how NixOS works, internally, so it might be useful to strike a balance between the two.

> I think if configuring the database is necessary, we should make this clear to the user in our module, including adding `description` and `example` in `settings`, and minimal assertions to make sure users really set them. If this program cannot be configured correctly without reading the document, then the user should be instructed to read the relevant document in the `description`.

Yes, I agree with this.

> Options configuring the database may be redundant, because this may limit the user's choice.

Although the choice of database will be limited, we will be lowering the entry level for using the software, which is more valuable, IMO. Advanced users will just configure whichever database they want, while beginners can just use the options until they're comfortable configuring their own databases.
