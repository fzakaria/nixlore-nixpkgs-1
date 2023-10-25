From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.tsja: init at 0.5.0
Date: Wed, 25 Oct 2023 08:49:25 +0000
Message-ID: <262224.rc1371388429@nixpkgs.nixlore.dev>
In-Reply-To: <262224.rc1370938150@nixpkgs.nixlore.dev>
References: <262224@nixpkgs.nixlore.dev> <262224.rc1370938150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262224#discussion_r1371388429
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tsja.nix b/nixos/tests/tsja.nix
> @@ -0,0 +1,33 @@
> [...]
> +        };
> +      };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +    master.wait_for_unit("postgresql")
> +    master.sleep(10)

I've seen other postgresql extension tests do this, but it seems to work without this line, so I removed it
