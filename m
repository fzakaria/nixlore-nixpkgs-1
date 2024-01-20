From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sat, 20 Jan 2024 10:00:19 +0000
Message-ID: <270727.rc1460340697@nixpkgs.nixlore.dev>
In-Reply-To: <270727.patch.60f529fc8277@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.patch.60f529fc8277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1460340697
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
> @@ -0,0 +1,29 @@
> [...]
> +      environment.etc."newgen".text = "newgen";
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.succeed("ls /etc")
> +    machine.succeed("findmnt --kernel --type overlay /etc")
> +    machine.fail("stat /etc/newgen")

Maybe we should test the mutability here too, by creating a file (or even better, modifying an existing one) and ensuring that the change survives the switch.
