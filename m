From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] foundationdb: make operational on nixos
Date: Thu, 06 Mar 2025 10:18:11 +0000
Message-ID: <379091.rc1983084464@nixpkgs.nixlore.dev>
In-Reply-To: <379091.rc1954760749@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev> <379091.rc1954760749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091#discussion_r1983084464
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/foundationdb.nix b/nixos/tests/foundationdb.nix
> @@ -0,0 +1,35 @@
> [...]
> +        };
> +    };
> +
> +    testScript =
> +      { nodes, ... }:
> +      ''
> +        server.wait_for_unit("foundationdb.service")
> +        server.succeed("fdbcli --exec status")

I agree, but for now "starting and initializing the db successfully without coredump" is the bar to clear.
