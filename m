From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanata: test enabling kanata using nixos-rebuild switch
Date: Thu, 15 Aug 2024 09:42:21 +0000
Message-ID: <333955.rc1718196611@nixpkgs.nixlore.dev>
In-Reply-To: <333955.rc1717570991@nixpkgs.nixlore.dev>
References: <333955@nixpkgs.nixlore.dev> <333955.rc1717570991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333955#discussion_r1718196611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kanata.nix b/nixos/tests/kanata.nix
> @@ -0,0 +1,34 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("default.target")
> +
> +    with subtest("enabling kanata at runtime, i.e., nixos-rebuild switch"):
> +      machine.succeed("/run/current-system/specialisation/withKanata/bin/switch-to-configuration switch")

Then this should be definitely a comment otherwise the next person is going to ask the themselves the same question.
