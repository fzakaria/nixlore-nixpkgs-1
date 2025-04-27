From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: Fix reference to non-existing attribute
Date: Sun, 27 Apr 2025 08:34:09 +0000
Message-ID: <402226.rc2062561648@nixpkgs.nixlore.dev>
In-Reply-To: <402226.rc2062561191@nixpkgs.nixlore.dev>
References: <402226@nixpkgs.nixlore.dev> <402226.rc2062561191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402226#discussion_r2062561648
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tzupdate/default.nix b/nixos/tests/tzupdate/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +    nodes.machine = {
> +      services.tzupdate.enable = true;
> +    };
> +
> +    testScript = ''
> +      start_all()
> +      machine.wait_for_unit("multi-user.target")

It can't, because the test is offline. I don't think I have the energy to figure out how to spoof whatever that service is talking to. (If you do, or know how, I'd be happy for the help.)
