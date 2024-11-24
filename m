From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Sun, 24 Nov 2024 13:37:09 +0000
Message-ID: <266880.rc1855452512@nixpkgs.nixlore.dev>
In-Reply-To: <266880.patch.cf594a3b838f@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev> <266880.patch.cf594a3b838f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#discussion_r1855452512
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docuseal-postgres.nix b/nixos/tests/docuseal-postgres.nix
> @@ -0,0 +1,47 @@
> [...]
> +          requires = [ "postgresql.service" ];
> +          after = [ "postgresql.service" ];
> +        };
> +      };
> +
> +    testScript = ''
> +      machine.wait_for_unit("multi-user.target")
> +      machine.wait_for_open_port(80)

Please also throw in a wait for the unit `docuseal.service`. The reason is that this will fail loudly and immediately if the unit does not come up e.g. due to a mistake in the configuration, instead of timing out after a long time because port 80 does not get opened.
