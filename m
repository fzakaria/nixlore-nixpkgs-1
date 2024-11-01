From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 01 Nov 2024 13:07:36 +0000
Message-ID: <332699.rc1825798811@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1825214050@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1825214050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825798811
X-GitHub-Login: h7x4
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

> [...] dbinit service doesn't start since it depends on the postgresql service, right?

As long as the dependencies of the `dbinit` service is set correctly (which they are with the `createLocalDatabase` conditionals), I think everything should be okay. The requires from the normal service unit will ensure this one is started beforehand as well.

> **PS:** database initialization is now done from the same service, which is much simpler.

Great, that was what I was asking for!
