From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 13 Sep 2024 08:35:32 +0000
Message-ID: <332699.rc1758437103@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1757083613@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1757083613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1758437103
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/libeufin/bank.nix b/nixos/modules/services/libeufin/bank.nix
> @@ -0,0 +1,121 @@
> [...]
> +        };
> +        requires = [ "${dbinitServiceName}.service" ];
> +        after = [ "${dbinitServiceName}.service" ];
> +        wantedBy = [ "multi-user.target" ]; # TODO slice?
> +      };
> +      ${dbinitServiceName} = {
> +        path = [ config.services.postgresql.package ];
> +        script =

You're right, an `ExecStart` is enough, here.
