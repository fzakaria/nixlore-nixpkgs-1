From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] foundationdb: make operational on nixos
Date: Thu, 13 Feb 2025 15:44:12 +0000
Message-ID: <379091.rc1954760749@nixpkgs.nixlore.dev>
In-Reply-To: <379091.patch.85552aec8108@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev> <379091.patch.85552aec8108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091#discussion_r1954760749
X-GitHub-Login: onny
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

Should we add more test cases like adding and reading stuff to the database?
