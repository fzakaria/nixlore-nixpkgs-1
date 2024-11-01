From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 01 Nov 2024 12:41:42 +0000
Message-ID: <332699.rc1825776166@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1825214050@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1825214050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825776166
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/libeufin/common.nix b/nixos/modules/services/libeufin/common.nix
> @@ -0,0 +1,161 @@
> [...]
> +              # only register initial accounts once
> +              if [ ! -e /var/lib/${serviceName}/init ]; then
> +                ${initialAccountRegistration}
> +
> +                touch /var/lib/${serviceName}/init
> +                echo "Bank initialisation complete"
> +              fi
> +            '';

> The requires = [ "${serviceName}-dbinit.service" ] and after = [ "${serviceName}-dbinit.service" ] should ensure that the services only can run when the database initialization has taken place and exits successfully.

Yes, but what I meant is that if we use remote databases for the bank and nexus, the dbinit service doesn't start since it depends on the postgresql service, right?

```nix
serviceDependencies =
  # The bank and nexus shouldn't initialise the database at the same time
  # This is only enforcable if both services are running on the same machine
  (lib.optionals (isNexus && cfgMain.bank.enable) [ "libeufin-bank-dbinit.service" ])
  ++ (lib.optionals cfg.createLocalDatabase [ "postgresql.service" ]);
```

That's why I changed it to this:

```nix
requires = lib.optionals cfg.createLocalDatabase [ "postgresql.service" ];
after = [ "network.target" ] ++ lib.optionals cfg.createLocalDatabase [ "postgresql.service" ];
```

**PS:** database initialization is now done from the same service, which is much simpler.

> It's a bit awkward to store a file on a local server stating that a remote database has been initialized, but that's a separate issue.

Yeah, but I didn't find any better solution than this.
